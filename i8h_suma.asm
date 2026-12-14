; Intel 8080 (CP/M): "Hello, world!" ir dvieju vienzenkliu skaiciu suma
; Ekrane: Hello, world!
;         2+2=4
; CP/M paslaugos: CALL 5, registre C - funkcijos numeris
;   1 - skaityti klavisa i A, 2 - rasyti simboli is E, 9 - rasyti teksta iki '$'
        ORG  100h       ; CP/M programos pradzia
        MVI  C, 9       ; funkcija 9: rasyti teksta
        LXI  D, TEKST   ; DE = teksto adresas
        CALL 5          ; ekrane "Hello, world!"

        MVI  C, 1       ; funkcija 1: skaityti klavisa
        CALL 5          ; A = pirmas skaitmuo, pvz. '2'
        SUI  '0'        ; '2' -> 2
        STA  SK         ; issaugome atmintyje

        MVI  C, 1
        CALL 5          ; A = '+', jo nereikia

        MVI  C, 1
        CALL 5          ; A = antras skaitmuo
        SUI  '0'        ; '2' -> 2
        LXI  H, SK      ; HL rodo i pirma skaiciu
        ADD  M          ; A = 2 + 2 = 4
        ADI  '0'        ; 4 -> '4'
        STA  SK         ; issaugome atsakyma

        MVI  C, 2       ; funkcija 2: rasyti simboli
        MVI  E, '='
        CALL 5          ; ekrane '='
        LDA  SK
        MOV  E, A
        MVI  C, 2
        CALL 5          ; ekrane '4'
        RET             ; grizti i CP/M

TEKST:  DB   'Hello, world!', 0Dh, 0Ah, '$'
SK:     DB   0          ; vieta skaiciui
