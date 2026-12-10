; ORVM assembly   registers: R0..R7   (R0 = return value)
; global data area: 0 bytes

; ---- function apply   frame 50 bytes, 38 instructions, cost 74
apply:
        LD    R0, op                    ; if op == '+' goto L2
        BEQ   R0, #'+', L2
        LD    R0, op                    ; if op == '-' goto L3
        BEQ   R0, #'-', L3
        LD    R0, op                    ; if op == '*' goto L4
        BEQ   R0, #'*', L4
        LD    R0, op                    ; if op == '/' goto L5
        BEQ   R0, #'/', L5
        JMP   L6                        ; goto L6
L2:
        LD    R0, a                     ; t2 = a + b
        LD    R1, b
        FADD  R0, R0, R1
        RET   R0                        ; return t2
L3:
        LD    R0, a                     ; t3 = a - b
        LD    R1, b
        FSUB  R0, R0, R1
        RET   R0                        ; return t3
L4:
        LD    R0, a                     ; t4 = a * b
        LD    R1, b
        FMUL  R0, R0, R1
        RET   R0                        ; return t4
L5:
        LD    R0, b                     ; if b != 0.0 goto L7
        BNE   R0, #0.0, L7
        OUT   #"  cannot divide by zero, result set to 0"; print "  cannot divide by zero, result set to 0"
        OUTLN                           ; println
        LDI   R0, #0.0                  ; return 0.0
        RET   R0
L7:
        LD    R0, a                     ; t5 = a / b
        LD    R1, b
        FDIV  R0, R0, R1
        RET   R0                        ; return t5
L6:
        OUT   #"  unknown operator '"   ; print "  unknown operator '"
        LD    R0, op                    ; print op
        OUT   R0
        OUT   #"'"                      ; print "'"
        OUTLN                           ; println
        LDI   R1, #0.0                  ; return 0.0
        RET   R1

; ---- function main   frame 105 bytes, 98 instructions, cost 171
main:
        OUT   #"What is your name?"     ; print "What is your name?"
        OUTLN                           ; println
        IN    R0, TEXT                  ; read name
        OUT   #"Hello, "                ; print "Hello, "
        OUT   R0                        ; print name
        OUT   #"! How many calculations?"; print "! How many calculations?"
        OUTLN                           ; println
        IN    R1, NUM                   ; read n
        LDI   R2, #0.0                  ; total = 0.0
        LDI   R3, #1                    ; i = 1
        ST    i, R3
        ST    n, R1
        ST    total, R2
L8:
        LD    R0, i                     ; if i > n goto L10
        LD    R1, n
        BGT   R0, R1, L10
        OUT   #"Calculation "           ; print "Calculation "
        LD    R0, i                     ; print i
        OUT   R0
        OUT   #": enter  number operator number"; print ": enter  number operator number"
        OUTLN                           ; println
        IN    R1, REAL                  ; read a
        IN    R2, LETTER                ; read op
        IN    R3, REAL                  ; read b
        PUSH  R1                        ; param a
        PUSH  R2                        ; param op
        PUSH  R3                        ; param b
        ST    a, R1                     ; r = call apply, 3
        ST    b, R3
        ST    op, R2
        CALL  apply
        OUT   #"  "                     ; print "  "
        LD    R1, a                     ; print a
        OUT   R1
        OUT   #" "                      ; print " "
        LD    R2, op                    ; print op
        OUT   R2
        OUT   #" "                      ; print " "
        LD    R3, b                     ; print b
        OUT   R3
        OUT   #" = "                    ; print " = "
        OUT   R0                        ; print r
        OUTLN                           ; println
        LD    R4, total                 ; total = total + r
        FADD  R4, R4, R0
        LD    R5, i                     ; i = i + 1
        INC   R5
        ST    i, R5                     ; goto L8
        ST    total, R4
        JMP   L8
L10:
        OUT   #"Sum of all results = "  ; print "Sum of all results = "
        LD    R0, total                 ; print total
        OUT   R0
        OUTLN                           ; println
        OUT   #"Enter 3 marks:"         ; print "Enter 3 marks:"
        OUTLN                           ; println
        LDI   R1, #0                    ; j = 0
        LDI   R2, #0                    ; t7 = 0
        ST    j, R1
        ST    t7, R2
L11:
        LD    R0, j                     ; if j >= 3 goto L13
        BGE   R0, #3, L13
        IN    R0, NUM                   ; read t2
        LD    R1, t7                    ; marks[t7] = t2
        STX   marks(R1), R0
        LD    R2, j                     ; j = j + 1
        INC   R2
        ADD   R1, R1, #4                ; t7 = t7 + 4
        ST    j, R2                     ; goto L11
        ST    t7, R1
        JMP   L11
L13:
        LD    R0, marks                 ; best = marks[0]
        LDI   R1, #1                    ; j.1 = 1
        LDI   R2, #4                    ; t8 = 4
        ST    best, R0
        ST    j.1, R1
        ST    t8, R2
L14:
        LD    R0, j.1                   ; if j.1 >= 3 goto L16
        BGE   R0, #3, L16
        LD    R0, t8                    ; t4 = marks[t8]
        LDX   R1, marks(R0)
        LD    R2, best                  ; if t4 <= best goto L17
        BLE   R1, R2, L17
        LD    R0, t8                    ; best = marks[t8]
        LDX   R1, marks(R0)
        ST    best, R1
L17:
        LD    R0, j.1                   ; j.1 = j.1 + 1
        INC   R0
        LD    R1, t8                    ; t8 = t8 + 4
        ADD   R1, R1, #4
        ST    j.1, R0                   ; goto L14
        ST    t8, R1
        JMP   L14
L16:
        OUT   #"Best mark = "           ; print "Best mark = "
        LD    R0, best                  ; print best
        OUT   R0
        OUTLN                           ; println
        HALT                            ; return
