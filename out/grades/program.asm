; ORVM assembly   registers: R0..R7   (R0 = return value)
; global data area: 0 bytes

; ---- function grade   frame 4 bytes, 10 instructions, cost 19
grade:
        LD    R0, m                     ; if m < 85 goto L1
        BLT   R0, #85, L1
        LDI   R0, #"A"                  ; return "A"
        RET   R0
L1:
        LD    R0, m                     ; if m < 70 goto L3
        BLT   R0, #70, L3
        LDI   R0, #"B"                  ; return "B"
        RET   R0
L3:
        LDI   R0, #"C"                  ; return "C"
        RET   R0

; ---- function main   frame 48 bytes, 28 instructions, cost 53
main:
        LDI   R0, #91                   ; marks[0] = 91
        ST    marks, R0
        LDI   R0, #74                   ; marks[4] = 74
        ST    marks+4, R0
        LDI   R0, #60                   ; marks[8] = 60
        ST    marks+8, R0
        LDI   R0, #0                    ; i = 0
        ST    i, R0
L5:
        LD    R0, i                     ; if i >= 3 goto L7
        BGE   R0, #3, L7
        OUT   #"student "               ; print "student "
        LD    R0, i                     ; t7 = i + 1
        ADD   R1, R0, #1
        OUT   R1                        ; print t7
        OUT   #": "                     ; print ": "
        SHL   R0, R0, #2                ; t2 = i * 4
        LDX   R0, marks(R0)             ; t3 = marks[t2]
        OUT   R0                        ; print t3
        OUT   #" -> "                   ; print " -> "
        PUSH  R0                        ; param t3
        ST    t7, R1                    ; t6 = call grade, 1
        CALL  grade
        OUT   R0                        ; print t6
        OUTLN                           ; println
        LD    R1, t7                    ; i = t7
        ST    i, R1                     ; goto L5
        JMP   L5
L7:
        HALT                            ; return
