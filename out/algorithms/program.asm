; ORVM assembly   registers: R0..R7   (R0 = return value)
; global data area: 4 bytes
;   calls        offset    0  NUM

; ---- function fib   frame 24 bytes, 19 instructions, cost 37
fib:
        LD    R0, calls                 ; calls = calls + 1
        INC   R0
        LD    R1, n                     ; if n >= 2 goto L1
        ST    calls, R0
        BGE   R1, #2, L1
        LD    R0, n                     ; return n
        RET   R0
L1:
        LD    R0, n                     ; t1 = n - 1
        SUB   R1, R0, #1
        PUSH  R1                        ; param t1
        CALL  fib                       ; t2 = call fib, 1
        LD    R1, n                     ; t3 = n - 2
        SUB   R1, R1, #2
        PUSH  R1                        ; param t3
        ST    t2, R0                    ; t4 = call fib, 1
        CALL  fib
        LD    R1, t2                    ; t5 = t2 + t4
        ADD   R1, R1, R0
        RET   R1                        ; return t5

; ---- function gcd   frame 12 bytes, 10 instructions, cost 23
gcd:
L2:
        LD    R0, b                     ; if b == 0 goto L3
        BEQ   R0, #0, L3
        LD    R0, a                     ; t = a % b
        LD    R1, b
        MOD   R0, R0, R1
        ST    a, R1                     ; goto L2
        ST    b, R0
        JMP   L2
L3:
        LD    R0, a                     ; return a
        RET   R0

; ---- function bubbleSort   frame 101 bytes, 47 instructions, cost 89
bubbleSort:
        LDI   R0, #0                    ; i = 0
        LD    R1, n                     ; t1 = n - 1
        DEC   R1
        ST    i, R0
        ST    t1, R1
L4:
        LD    R0, i                     ; if i >= t1 goto L6
        LD    R1, t1
        BGE   R0, R1, L6
        LDI   R0, #FALSE                ; swapped = FALSE
        LDI   R1, #0                    ; j = 0
        LD    R2, t1                    ; t3 = t1 - i
        LD    R3, i
        SUB   R4, R2, R3
        ST    j, R1
        ST    swapped, R0
        ST    t3, R4
L7:
        LD    R0, j                     ; if j >= t3 goto L9
        LD    R1, t3
        BGE   R0, R1, L9
        LD    R0, j                     ; t16 = j * 4
        SHL   R1, R0, #2
        LDX   R2, v(R1)                 ; t5 = v[t16]
        INC   R0                        ; t18 = j + 1
        SHL   R3, R0, #2                ; t19 = t18 * 4
        LDX   R4, v(R3)                 ; t8 = v[t19]
        ST    t16, R1                   ; if t5 <= t8 goto L10
        ST    t18, R0
        ST    t19, R3
        BLE   R2, R4, L10
        LD    R0, t16                   ; tmp = v[t16]
        LDX   R1, v(R0)
        LD    R2, t19                   ; t13 = v[t19]
        LDX   R3, v(R2)
        STX   v(R0), R3                 ; v[t16] = t13
        STX   v(R2), R1                 ; v[t19] = tmp
        LDI   R4, #TRUE                 ; swapped = TRUE
        ST    swapped, R4
L10:
        LD    R0, t18                   ; j = t18
        ST    j, R0                     ; goto L7
        JMP   L7
L9:
        LD    R0, swapped               ; ifFalse swapped goto L6
        BZ    R0, L6
        LD    R0, i                     ; i = i + 1
        INC   R0
        ST    i, R0                     ; goto L4
        JMP   L4
L6:
        RET                             ; return

; ---- function binarySearch   frame 56 bytes, 34 instructions, cost 66
binarySearch:
        LDI   R0, #0                    ; lo = 0
        LD    R1, n                     ; hi = n - 1
        DEC   R1
        ST    hi, R1
        ST    lo, R0
L12:
        LD    R0, lo                    ; if lo > hi goto L13
        LD    R1, hi
        BGT   R0, R1, L13
        LD    R0, lo                    ; t1 = lo + hi
        LD    R1, hi
        ADD   R2, R0, R1
        DIV   R2, R2, #2                ; mid = t1 / 2
        SHL   R3, R2, #2                ; t7 = mid * 4
        LDX   R4, v(R3)                 ; t3 = v[t7]
        LD    R5, key                   ; if t3 != key goto L14
        ST    mid, R2
        ST    t7, R3
        BNE   R4, R5, L14
        LD    R0, mid                   ; return mid
        RET   R0
L14:
        LD    R0, t7                    ; t5 = v[t7]
        LDX   R0, v(R0)
        LD    R1, key                   ; if t5 >= key goto L15
        BGE   R0, R1, L15
        LD    R0, mid                   ; lo = mid + 1
        INC   R0
        ST    lo, R0                    ; goto L12
        JMP   L12
L15:
        LD    R0, mid                   ; hi = mid - 1
        DEC   R0
        ST    hi, R0                    ; goto L12
        JMP   L12
L13:
        LDI   R0, #-1                   ; return -1
        RET   R0

; ---- function join   frame 52 bytes, 29 instructions, cost 61
join:
        LDI   R0, #"["                  ; s = "["
        LDI   R1, #0                    ; i = 0
        LDI   R2, #0                    ; t5 = 0
        ST    i, R1
        ST    s, R0
        ST    t5, R2
L17:
        LD    R0, i                     ; if i >= n goto L19
        LD    R1, n
        BGE   R0, R1, L19
        LD    R0, i                     ; if i <= 0 goto L20
        BLE   R0, #0, L20
        LD    R0, s                     ; s = concat s, ", "
        CAT   R0, R0, #", "
        ST    s, R0
L20:
        LD    R0, t5                    ; t2 = v[t5]
        LDX   R1, v(R0)
        CVT   R1, R1, TEXT              ; t3 = (TEXT) t2
        LD    R2, s                     ; s = concat s, t3
        CAT   R2, R2, R1
        LD    R3, i                     ; i = i + 1
        INC   R3
        ADD   R0, R0, #4                ; t5 = t5 + 4
        ST    i, R3                     ; goto L17
        ST    s, R2
        ST    t5, R0
        JMP   L17
L19:
        LD    R0, s                     ; t4 = concat s, "]"
        CAT   R0, R0, #"]"
        RET   R0                        ; return t4

; ---- function isPrime   frame 16 bytes, 22 instructions, cost 46
isPrime:
        LD    R0, n                     ; if n >= 2 goto L21
        BGE   R0, #2, L21
        LDI   R0, #FALSE                ; return FALSE
        RET   R0
L21:
        LDI   R0, #2                    ; d = 2
        ST    d, R0
L22:
        LD    R0, d                     ; t1 = d * d
        MUL   R1, R0, R0
        LD    R2, n                     ; if t1 > n goto L24
        BGT   R1, R2, L24
        LD    R0, n                     ; t2 = n % d
        LD    R1, d
        MOD   R2, R0, R1
        BNE   R2, #0, L25               ; if t2 != 0 goto L25
        LDI   R0, #FALSE                ; return FALSE
        RET   R0
L25:
        LD    R0, d                     ; d = d + 1
        INC   R0
        ST    d, R0                     ; goto L22
        JMP   L22
L24:
        LDI   R0, #TRUE                 ; return TRUE
        RET   R0

; ---- function power   frame 24 bytes, 17 instructions, cost 34
power:
        LDI   R0, #1.0                  ; r = 1.0
        LDI   R1, #0                    ; i = 0
        ST    i, R1
        ST    r, R0
L26:
        LD    R0, e                     ; if e == 0 goto L28
        BEQ   R0, #0, L28
        LD    R0, r                     ; r = r * base
        LD    R1, base
        FMUL  R0, R0, R1
        LD    R2, i                     ; i = i + 1
        INC   R2
        LD    R3, e                     ; if i < e goto L26
        ST    i, R2
        ST    r, R0
        BLT   R2, R3, L26
L28:
        LD    R0, r                     ; return r
        RET   R0

; ---- function main   frame 233 bytes, 215 instructions, cost 430
main:
        LDI   R0, #0                    ; calls = 0
        LDI   R1, #42                   ; data[0] = 42
        ST    data, R1
        LDI   R1, #7                    ; data[4] = 7
        ST    data+4, R1
        LDI   R1, #19                   ; data[8] = 19
        ST    data+8, R1
        LDI   R1, #3                    ; data[12] = 3
        ST    data+12, R1
        LDI   R1, #88                   ; data[16] = 88
        ST    data+16, R1
        LDI   R1, #21                   ; data[20] = 21
        ST    data+20, R1
        LDI   R1, #5                    ; data[24] = 5
        ST    data+24, R1
        LDI   R1, #64                   ; data[28] = 64
        ST    data+28, R1
        OUT   #"before: "               ; print "before: "
        PUSHA data                      ; param &data
        PUSH  #8                        ; param 8
        ST    calls, R0                 ; t1 = call join, 2
        CALL  join
        OUT   R0                        ; print t1
        OUTLN                           ; println
        PUSHA data                      ; param &data
        PUSH  #8                        ; param 8
        CALL  bubbleSort                ; call bubbleSort, 2
        OUT   #"after:  "               ; print "after:  "
        PUSHA data                      ; param &data
        PUSH  #8                        ; param 8
        CALL  join                      ; t2 = call join, 2
        OUT   R0                        ; print t2
        OUTLN                           ; println
        OUT   #"index of 21 = "         ; print "index of 21 = "
        PUSHA data                      ; param &data
        PUSH  #8                        ; param 8
        PUSH  #21                       ; param 21
        CALL  binarySearch              ; t3 = call binarySearch, 3
        OUT   R0                        ; print t3
        OUT   #", index of 50 = "       ; print ", index of 50 = "
        PUSHA data                      ; param &data
        PUSH  #8                        ; param 8
        PUSH  #50                       ; param 50
        CALL  binarySearch              ; t4 = call binarySearch, 3
        OUT   R0                        ; print t4
        OUTLN                           ; println
        OUT   #"fib(15) = "             ; print "fib(15) = "
        PUSH  #15                       ; param 15
        CALL  fib                       ; t5 = call fib, 1
        OUT   R0                        ; print t5
        OUT   #" using "                ; print " using "
        LD    R1, calls                 ; print calls
        OUT   R1
        OUT   #" calls"                 ; print " calls"
        OUTLN                           ; println
        OUT   #"gcd(84, 36) = "         ; print "gcd(84, 36) = "
        PUSH  #84                       ; param 84
        PUSH  #36                       ; param 36
        CALL  gcd                       ; t6 = call gcd, 2
        OUT   R0                        ; print t6
        OUTLN                           ; println
        LDI   R1, #""                   ; primes = ""
        LDI   R2, #0                    ; count = 0
        LDI   R3, #2                    ; n = 2
        ST    count, R2
        ST    n, R3
        ST    primes, R1
L30:
        LD    R0, count                 ; if count >= 10 goto L32
        BGE   R0, #10, L32
        LD    R0, n                     ; param n
        PUSH  R0
        CALL  isPrime                   ; t7 = call isPrime, 1
        BZ    R0, L31                   ; ifFalse t7 goto L31
        LD    R0, n                     ; t8 = (TEXT) n
        CVT   R1, R0, TEXT
        LD    R2, primes                ; t9 = concat primes, t8
        CAT   R2, R2, R1
        CAT   R2, R2, #" "              ; primes = concat t9, " "
        LD    R3, count                 ; count = count + 1
        INC   R3
        ST    count, R3
        ST    primes, R2
L31:
        LD    R0, n                     ; n = n + 1
        INC   R0
        ST    n, R0                     ; goto L30
        JMP   L30
L32:
        OUT   #"first 10 primes: "      ; print "first 10 primes: "
        LD    R0, primes                ; print primes
        OUT   R0
        OUTLN                           ; println
        LDI   R1, #1                    ; r = 1
        LDI   R2, #2                    ; t27 = 2
        ST    r, R1
        ST    t27, R2
L34:
        LD    R0, r                     ; if r > 4 goto L36
        BGT   R0, #4, L36
        LDI   R0, #""                   ; row = ""
        LDI   R1, #1                    ; c = 1
        ST    c, R1
        ST    row, R0
L37:
        LD    R0, c                     ; if c > 10 goto L39
        BGT   R0, #10, L39
        LD    R0, c                     ; if c > t27 goto L39
        LD    R1, t27
        BGT   R0, R1, L39
        LD    R0, r                     ; t11 = r * c
        LD    R1, c
        MUL   R2, R0, R1
        CVT   R2, R2, TEXT              ; t12 = (TEXT) t11
        LD    R3, row                   ; t13 = concat row, t12
        CAT   R3, R3, R2
        CAT   R3, R3, #"\t"             ; row = concat t13, "\t"
        INC   R1                        ; c = c + 1
        ST    c, R1                     ; goto L37
        ST    row, R3
        JMP   L37
L39:
        LD    R0, row                   ; print row
        OUT   R0
        OUTLN                           ; println
        LD    R1, r                     ; r = r + 1
        INC   R1
        LD    R2, t27                   ; t27 = t27 + 2
        ADD   R2, R2, #2
        ST    r, R1                     ; goto L34
        ST    t27, R2
        JMP   L34
L36:
        LDI   R0, #1                    ; k = 1
        ST    k, R0
L41:
        LD    R0, k                     ; if k > 4 goto L43
        BGT   R0, #4, L43
        LDI   R0, #""                   ; msg = ""
        LD    R1, k                     ; if k == 1 goto L45
        ST    msg, R0
        BEQ   R1, #1, L45
        LD    R0, k                     ; if k == 2 goto L46
        BEQ   R0, #2, L46
        LD    R0, k                     ; if k == 3 goto L47
        BEQ   R0, #3, L47
        JMP   L48                       ; goto L48
L45:
        LDI   R0, #"one"                ; msg = "one"
        ST    msg, R0                   ; goto L44
        JMP   L44
L46:
        LDI   R0, #"two+"               ; msg = "two+"
        ST    msg, R0
L47:
        LD    R0, msg                   ; msg = concat msg, "three"
        CAT   R0, R0, #"three"
        ST    msg, R0                   ; goto L44
        JMP   L44
L48:
        LDI   R0, #"many"               ; msg = "many"
        ST    msg, R0
L44:
        LD    R0, k                     ; print k
        OUT   R0
        OUT   #" -> "                   ; print " -> "
        LD    R1, msg                   ; print msg
        OUT   R1
        OUTLN                           ; println
        INC   R0                        ; k = k + 1
        ST    k, R0                     ; goto L41
        JMP   L41
L43:
        LDI   R0, #'A'                  ; ch = 'A'
        LDI   R1, #""                   ; abc = ""
        ST    abc, R1
        ST    ch, R0
L49:
        LD    R0, ch                    ; if ch > 'E' goto L50
        BGT   R0, #'E', L50
        LD    R0, ch                    ; t15 = (TEXT) ch
        CVT   R1, R0, TEXT
        LD    R2, abc                   ; abc = concat abc, t15
        CAT   R2, R2, R1
        CVT   R0, R0, NUM               ; t16 = (NUM) ch
        INC   R0                        ; t17 = t16 + 1
        CVT   R0, R0, LETTER            ; ch = (LETTER) t17
        ST    abc, R2                   ; goto L49
        ST    ch, R0
        JMP   L49
L50:
        OUT   #"letters: "              ; print "letters: "
        LD    R0, abc                   ; print abc
        OUT   R0
        OUT   #", code of 'Z' = "       ; print ", code of 'Z' = "
        OUT   #90                       ; print 90
        OUTLN                           ; println
        OUT   #"inner x = "             ; print "inner x = "
        OUT   #2                        ; print 2
        OUTLN                           ; println
        OUT   #"outer x = "             ; print "outer x = "
        OUT   #1                        ; print 1
        OUTLN                           ; println
        OUT   #"2.5^3 = "               ; print "2.5^3 = "
        PUSH  #2.5                      ; param 2.5
        PUSH  #3                        ; param 3
        CALL  power                     ; t19 = call power, 2
        OUT   R0                        ; print t19
        OUT   #", 7/2 = "               ; print ", 7/2 = "
        OUT   #3                        ; print 3
        OUT   #", 7.0/2 = "             ; print ", 7.0/2 = "
        OUT   #3.5                      ; print 3.5
        OUT   #", -7 % 3 = "            ; print ", -7 % 3 = "
        OUT   #-1                       ; print -1
        OUTLN                           ; println
        PUSH  #97                       ; param 97
        CALL  isPrime                   ; t25 = call isPrime, 1
        BZ    R0, L51                   ; ifFalse t25 goto L51
        PUSH  #91                       ; param 91
        CALL  isPrime                   ; t26 = call isPrime, 1
        BNZ   R0, L51                   ; if t26 goto L51
        LDI   R0, #TRUE                 ; p = TRUE
        ST    p, R0                     ; goto L52
        JMP   L52
L51:
        LDI   R0, #FALSE                ; p = FALSE
        ST    p, R0
L52:
        OUT   #"97 prime and 91 not prime: "; print "97 prime and 91 not prime: "
        LD    R0, p                     ; print p
        OUT   R0
        OUTLN                           ; println
        HALT                            ; return
