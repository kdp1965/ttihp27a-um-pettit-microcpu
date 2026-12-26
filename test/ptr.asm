; An 8-bit pointer and an 8-bit count in register pairs, without INCP and DECP.
; Write (low nibble + high nibble of the address) into the 40 cells from 0x0A:
; the pointer {R1, R0} is stepped by INC R0 with a carry into R1 when R0 wraps,
; and {R3, R2} counts the loop down by DEC R2 with a borrow from R3.
; Then output ports 4 and 5, the last two, get 0xA and 0x5.
        LDI 0x0A
        ST  R0
        LDI 0
        ST  R1          ; pointer {R1, R0} = 0x0A
        LDI 8
        ST  R2
        LDI 2
        ST  R3          ; count {R3, R2} = 0x28 = 40
        JMP loop
        .page
loop:   LD  R0
        ADD R1
        STM             ; mem[{R1, R0}] = R0 + R1
        INC R0          ; the pointer, 8 bits:
        BNZ count
        INC R1          ;   R0 wrapped, carry into R1
count:  LD  R2          ; the count, 8 bits:
        BNZ down
        DEC R3          ;   R2 is 0, borrow from R3
down:   DEC R2
        BNZ loop        ;   R2 not 0: more
        LD  R3
        BNZ loop        ;   R2 is 0 but R3 not: more
        JMP done
        .page
done:   LDI 0xA
        OUT 4
        LDI 0x5
        OUT 5
        HALT
