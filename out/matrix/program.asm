; ORVM assembly   registers: R0..R7   (R0 = return value)
; global data area: 4 bytes
;   N            offset    0  NUM

; ---- function fill   frame 48 bytes, 20 instructions, cost 45
fill:
        LDI   R0, #0                    ; i = 0
        LD    R1, N                     ; t1 = N * N
        MUL   R2, R1, R1
        ST    i, R0
        ST    t1, R2
L1:
        LD    R0, i                     ; if i >= t1 goto L3
        LD    R1, t1
        BGE   R0, R1, L3
        LD    R0, i                     ; t2 = i * 4
        SHL   R1, R0, #2
        ADD   R2, R0, #1                ; t8 = i + 1
        LD    R3, seed                  ; t4 = seed * t8
        MUL   R4, R3, R2
        MUL   R0, R0, R0                ; t5 = i * i
        ADD   R4, R4, R0                ; t6 = t4 + t5
        MOD   R4, R4, #10               ; t7 = t6 % 10
        STX   m(R1), R4                 ; m[t2] = t7
        ST    i, R2                     ; goto L1
        JMP   L1
L3:
        RET                             ; return

; ---- function multiply   frame 88 bytes, 53 instructions, cost 101
multiply:
        LDI   R0, #0                    ; i = 0
        ST    i, R0
L4:
        LD    R0, i                     ; if i >= N goto L6
        LD    R1, N
        BGE   R0, R1, L6
        LDI   R0, #0                    ; j = 0
        LD    R1, i                     ; t1 = i * N
        LD    R2, N
        MUL   R3, R1, R2
        ST    j, R0
        ST    t1, R3
L7:
        LD    R0, j                     ; if j >= N goto L9
        LD    R1, N
        BGE   R0, R1, L9
        LDI   R0, #0                    ; sum = 0
        LDI   R1, #0                    ; k = 0
        ST    k, R1
        ST    sum, R0
L10:
        LD    R0, k                     ; if k >= N goto L12
        LD    R1, N
        BGE   R0, R1, L12
        LD    R0, t1                    ; t2 = t1 + k
        LD    R1, k
        ADD   R2, R0, R1
        SHL   R2, R2, #2                ; t3 = t2 * 4
        LDX   R2, a(R2)                 ; t4 = a[t3]
        LD    R3, N                     ; t5 = k * N
        MUL   R4, R1, R3
        LD    R5, j                     ; t6 = t5 + j
        ADD   R4, R4, R5
        SHL   R4, R4, #2                ; t7 = t6 * 4
        LDX   R4, b(R4)                 ; t8 = b[t7]
        MUL   R2, R2, R4                ; t9 = t4 * t8
        LD    R6, sum                   ; sum = sum + t9
        ADD   R6, R6, R2
        INC   R1                        ; k = k + 1
        ST    k, R1                     ; goto L10
        ST    sum, R6
        JMP   L10
L12:
        LD    R0, t1                    ; t11 = t1 + j
        LD    R1, j
        ADD   R2, R0, R1
        SHL   R2, R2, #2                ; t12 = t11 * 4
        LD    R3, sum                   ; c[t12] = sum
        STX   c(R2), R3
        INC   R1                        ; j = j + 1
        ST    j, R1                     ; goto L7
        JMP   L7
L9:
        LD    R0, i                     ; i = i + 1
        INC   R0
        ST    i, R0                     ; goto L4
        JMP   L4
L6:
        RET                             ; return

; ---- function printMatrix   frame 64 bytes, 40 instructions, cost 75
printMatrix:
        LD    R0, title                 ; print title
        OUT   R0
        OUTLN                           ; println
        LDI   R1, #0                    ; i = 0
        ST    i, R1
L13:
        LD    R0, i                     ; if i >= N goto L15
        LD    R1, N
        BGE   R0, R1, L15
        LDI   R0, #"  "                 ; row = "  "
        LDI   R1, #0                    ; j = 0
        LD    R2, i                     ; t1 = i * N
        LD    R3, N
        MUL   R4, R2, R3
        ST    j, R1
        ST    row, R0
        ST    t1, R4
L16:
        LD    R0, j                     ; if j >= N goto L18
        LD    R1, N
        BGE   R0, R1, L18
        LD    R0, t1                    ; t2 = t1 + j
        LD    R1, j
        ADD   R2, R0, R1
        SHL   R2, R2, #2                ; t3 = t2 * 4
        LDX   R2, m(R2)                 ; t4 = m[t3]
        CVT   R2, R2, TEXT              ; t5 = (TEXT) t4
        LD    R3, row                   ; t6 = concat row, t5
        CAT   R3, R3, R2
        CAT   R3, R3, #" "              ; row = concat t6, " "
        INC   R1                        ; j = j + 1
        ST    j, R1                     ; goto L16
        ST    row, R3
        JMP   L16
L18:
        LD    R0, row                   ; print row
        OUT   R0
        OUTLN                           ; println
        LD    R1, i                     ; i = i + 1
        INC   R1
        ST    i, R1                     ; goto L13
        JMP   L13
L15:
        RET                             ; return

; ---- function trace   frame 32 bytes, 21 instructions, cost 39
trace:
        LDI   R0, #0                    ; t = 0
        LDI   R1, #0                    ; i = 0
        ST    i, R1
        ST    t, R0
L19:
        LD    R0, i                     ; if i >= N goto L21
        LD    R1, N
        BGE   R0, R1, L21
        LD    R0, i                     ; t1 = i * N
        LD    R1, N
        MUL   R2, R0, R1
        ADD   R2, R2, R0                ; t2 = t1 + i
        SHL   R2, R2, #2                ; t3 = t2 * 4
        LDX   R2, m(R2)                 ; t4 = m[t3]
        LD    R3, t                     ; t = t + t4
        ADD   R3, R3, R2
        INC   R0                        ; i = i + 1
        ST    i, R0                     ; goto L19
        ST    t, R3
        JMP   L19
L21:
        LD    R0, t                     ; return t
        RET   R0

; ---- function mixed   frame 168 bytes, 38 instructions, cost 71
mixed:
        LD    R0, a                     ; s1 = a + b
        LD    R1, b
        ADD   R2, R0, R1
        LD    R3, c                     ; s2 = b + c
        ADD   R4, R1, R3
        LD    R5, d                     ; s3 = c + d
        ADD   R6, R3, R5
        LD    R7, e                     ; s4 = d + e
        ADD   R0, R5, R7
        LD    R1, a                     ; s5 = e + a
        ADD   R3, R7, R1
        MUL   R1, R2, R4                ; t1 = s1 * s2
        MUL   R5, R6, R0                ; t2 = s3 * s4
        SUB   R1, R1, R5                ; t3 = t1 - t2
        ADD   R1, R1, R3                ; p = t3 + s5
        ADD   R2, R2, R4                ; t4 = s1 + s2
        ADD   R2, R2, R6                ; t5 = t4 + s3
        ADD   R2, R2, R0                ; t6 = t5 + s4
        ADD   R2, R2, R3                ; t7 = t6 + s5
        CVT   R2, R2, REAL              ; t8 = (REAL) t7
        FDIV  R2, R2, #2.0              ; q = t8 / 2.0
        CVT   R1, R1, REAL              ; t9 = (REAL) p
        FADD  R1, R1, R2                ; t10 = t9 + q
        LD    R0, a                     ; t11 = a * b
        LD    R2, b
        MUL   R0, R0, R2
        LD    R2, c                     ; t12 = t11 * c
        MUL   R0, R0, R2
        CVT   R0, R0, REAL              ; t13 = (REAL) t12
        FSUB  R1, R1, R0                ; t14 = t10 - t13
        LD    R0, d                     ; t15 = d % 4
        MOD   R0, R0, #4
        CVT   R0, R0, REAL              ; t16 = (REAL) t15
        FADD  R1, R1, R0                ; t17 = t14 + t16
        DIV   R7, R7, #2                ; t18 = e / 2
        CVT   R7, R7, REAL              ; t19 = (REAL) t18
        FSUB  R1, R1, R7                ; t20 = t17 - t19
        RET   R1                        ; return t20

; ---- function main   frame 148 bytes, 45 instructions, cost 101
main:
        LDI   R0, #3                    ; N = 3
        PUSHA a                         ; param &a
        PUSH  #3                        ; param 3
        ST    N, R0                     ; call fill, 2
        CALL  fill
        PUSHA b                         ; param &b
        PUSH  #7                        ; param 7
        CALL  fill                      ; call fill, 2
        PUSHA a                         ; param &a
        PUSHA b                         ; param &b
        PUSHA c                         ; param &c
        CALL  multiply                  ; call multiply, 3
        PUSH  #"A ="                    ; param "A ="
        PUSHA a                         ; param &a
        CALL  printMatrix               ; call printMatrix, 2
        PUSH  #"B ="                    ; param "B ="
        PUSHA b                         ; param &b
        CALL  printMatrix               ; call printMatrix, 2
        PUSH  #"A x B ="                ; param "A x B ="
        PUSHA c                         ; param &c
        CALL  printMatrix               ; call printMatrix, 2
        OUT   #"trace(A x B) = "        ; print "trace(A x B) = "
        PUSHA c                         ; param &c
        CALL  trace                     ; t1 = call trace, 1
        OUT   R0                        ; print t1
        OUTLN                           ; println
        OUT   #"mixed(1,2,3,4,5) = "    ; print "mixed(1,2,3,4,5) = "
        PUSH  #1                        ; param 1
        PUSH  #2                        ; param 2
        PUSH  #3                        ; param 3
        PUSH  #4                        ; param 4
        PUSH  #5                        ; param 5
        CALL  mixed                     ; t2 = call mixed, 5
        OUT   R0                        ; print t2
        OUTLN                           ; println
        OUT   #"mixed(x,y,x+y,x*y,x-y) = "; print "mixed(x,y,x+y,x*y,x-y) = "
        PUSH  #7                        ; param 7
        PUSH  #3                        ; param 3
        PUSH  #10                       ; param 10
        PUSH  #21                       ; param 21
        PUSH  #4                        ; param 4
        CALL  mixed                     ; t6 = call mixed, 5
        OUT   R0                        ; print t6
        OUTLN                           ; println
        HALT                            ; return
