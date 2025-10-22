.CODE
PUBLIC main
main PROC

sub rsp, 08h
sub rsp, 01140h

; --- wImageNt buffer başlangıcı ---
;mov     rbx, OFFSET wImageNt
lea rbx,[rsp+0740h]
; \??\C:\Windows\System32\calc.exe → UTF-16 manuel
mov     byte ptr [rbx+0], '\'
mov     byte ptr [rbx+1], 0
mov     byte ptr [rbx+2], '?'
mov     byte ptr [rbx+3], 0
mov     byte ptr [rbx+4], '?'
mov     byte ptr [rbx+5], 0
mov     byte ptr [rbx+6], '\'
mov     byte ptr [rbx+7], 0
mov     byte ptr [rbx+8], 'C'
mov     byte ptr [rbx+9], 0
mov     byte ptr [rbx+10], ':'
mov     byte ptr [rbx+11], 0
mov     byte ptr [rbx+12], '\'
mov     byte ptr [rbx+13], 0
mov     byte ptr [rbx+14], 'W'
mov     byte ptr [rbx+15], 0
mov     byte ptr [rbx+16], 'i'
mov     byte ptr [rbx+17], 0
mov     byte ptr [rbx+18], 'n'
mov     byte ptr [rbx+19], 0
mov     byte ptr [rbx+20], 'd'
mov     byte ptr [rbx+21], 0
mov     byte ptr [rbx+22], 'o'
mov     byte ptr [rbx+23], 0
mov     byte ptr [rbx+24], 'w'
mov     byte ptr [rbx+25], 0
mov     byte ptr [rbx+26], 's'
mov     byte ptr [rbx+27], 0
mov     byte ptr [rbx+28], '\'
mov     byte ptr [rbx+29], 0
mov     byte ptr [rbx+30], 'S'
mov     byte ptr [rbx+31], 0
mov     byte ptr [rbx+32], 'y'
mov     byte ptr [rbx+33], 0
mov     byte ptr [rbx+34], 's'
mov     byte ptr [rbx+35], 0
mov     byte ptr [rbx+36], 't'
mov     byte ptr [rbx+37], 0
mov     byte ptr [rbx+38], 'e'
mov     byte ptr [rbx+39], 0
mov     byte ptr [rbx+40], 'm'
mov     byte ptr [rbx+41], 0
mov     byte ptr [rbx+42], '3'
mov     byte ptr [rbx+43], 0
mov     byte ptr [rbx+44], '2'
mov     byte ptr [rbx+45], 0
mov     byte ptr [rbx+46], '\'
mov     byte ptr [rbx+47], 0
mov     byte ptr [rbx+48], 'c'
mov     byte ptr [rbx+49], 0
mov     byte ptr [rbx+50], 'a'
mov     byte ptr [rbx+51], 0
mov     byte ptr [rbx+52], 'l'
mov     byte ptr [rbx+53], 0
mov     byte ptr [rbx+54], 'c'
mov     byte ptr [rbx+55], 0
mov     byte ptr [rbx+56], '.'
mov     byte ptr [rbx+57], 0
mov     byte ptr [rbx+58], 'e'
mov     byte ptr [rbx+59], 0
mov     byte ptr [rbx+60], 'x'
mov     byte ptr [rbx+61], 0
mov     byte ptr [rbx+62], 'e'
mov     byte ptr [rbx+63], 0
mov     byte ptr [rbx+64], 0       ; null terminator
mov     byte ptr [rbx+65], 0

; --- wImageUser → wImageNt+8 adresini ver ---

;mov     rbx, OFFSET wImageUser
lea     rbx,[rsp+0340h]
lea     rax, [rsp+0748h]
mov     qword ptr [rbx], rax


; --- init UNICODE_STRING: usImageUser ---
    mov     word ptr [rsp+0F60h], 038h        ; Length = 0x38 (56 byte = 28 wchar)
    mov     word ptr [rsp+0F62h], 03Ah        ; MaximumLength = 0x3A
    lea     rax, [rsp+0340h]                  ; &wImageUser (string buffer)
    mov     qword ptr [rsp+0F68h], rax        ; Buffer = &wImageUser


    ; --- RtlInitUnicodeString(&usImageNt, L"\\??\\C:\\Windows\\System32\\calc.exe") eşdeğeri ---

mov     word ptr [rsp+0FC0h], 040h      ; Length = 34 * 2 = 0x44 (68)
mov     word ptr [rsp+0FC0h+2], 042h    ; MaximumLength = 0x46 (70)
lea     rax, [rsp+0740h]                  ; rax = adresi al
mov     qword ptr [rsp+0FC0h+8], rax   ; Buffer = &wImageNt


; --- usParams ---
mov word ptr [rbx+32h], 0        ; Length = 0
mov word ptr [rbx+34h], 2        ; MaximumLength = 2 (null terminator)
mov qword ptr [rbx+32h+8], 0     ; Buffer = NULL



; --- create ProcessParameters ---


; stack üzerinde rsp+01130h için alan ayır
; stack üzerinde rsp+01130h için 0410 byte yer ayır

; --- CurrentDirectory conversion ---
; rcx, rdx, r8, r9 -> MultiByteToWideChar parametreleri
    ;mov     rbx, OFFSET envBuffer
    lea     rbx, [rsp-01800h]

    mov     byte ptr [rbx+0],  'S'
    mov     byte ptr [rbx+1],  0
    mov     byte ptr [rbx+2],  'y'
    mov     byte ptr [rbx+3],  0
    mov     byte ptr [rbx+4],  's'
    mov     byte ptr [rbx+5],  0
    mov     byte ptr [rbx+6],  't'
    mov     byte ptr [rbx+7],  0
    mov     byte ptr [rbx+8],  'e'
    mov     byte ptr [rbx+9],  0
    mov     byte ptr [rbx+10], 'm'
    mov     byte ptr [rbx+11], 0
    mov     byte ptr [rbx+12], 'R'
    mov     byte ptr [rbx+13], 0
    mov     byte ptr [rbx+14], 'o'
    mov     byte ptr [rbx+15], 0
    mov     byte ptr [rbx+16], 'o'
    mov     byte ptr [rbx+17], 0
    mov     byte ptr [rbx+18], 't'
    mov     byte ptr [rbx+19], 0
    mov     byte ptr [rbx+20], '='
    mov     byte ptr [rbx+21], 0
    mov     byte ptr [rbx+22], 'C'
    mov     byte ptr [rbx+23], 0
    mov     byte ptr [rbx+24], ':'
    mov     byte ptr [rbx+25], 0
    mov     byte ptr [rbx+26], '\'
    mov     byte ptr [rbx+27], 0
    mov     byte ptr [rbx+28], 'W'
    mov     byte ptr [rbx+29], 0
    mov     byte ptr [rbx+30], 'i'
    mov     byte ptr [rbx+31], 0
    mov     byte ptr [rbx+32], 'n'
    mov     byte ptr [rbx+33], 0
    mov     byte ptr [rbx+34], 'd'
    mov     byte ptr [rbx+35], 0
    mov     byte ptr [rbx+36], 'o'
    mov     byte ptr [rbx+37], 0
    mov     byte ptr [rbx+38], 'w'
    mov     byte ptr [rbx+39], 0
    mov     byte ptr [rbx+40], 's'
    mov     byte ptr [rbx+41], 0

    ; Tek null terminator
    mov     byte ptr [rbx+42], 0
    mov     byte ptr [rbx+43], 0

    ; İkinci null terminator (environment block sonu)
    mov     byte ptr [rbx+44], 0
    mov     byte ptr [rbx+45], 0




; --- envBuffer version ---

lea     rbx, [rsp+0B40h]

mov     byte ptr [rbx+0],  'C'
mov     byte ptr [rbx+1],  0
mov     byte ptr [rbx+2],  ':'
mov     byte ptr [rbx+3],  0
mov     byte ptr [rbx+4],  '\'
mov     byte ptr [rbx+5],  0
mov     byte ptr [rbx+6],  0
mov     byte ptr [rbx+7],  0




sub     rsp, 02000h
lea     rbx, [rsp]
mov     qword ptr [rsp+02000h+01130h], rbx

; stack sıfırlama (0410 byte → 0410 / 8 = 82 qword)
mov     dword ptr [rbx+000h], 06b0h
mov     dword ptr [rbx+04h], 06b0h
mov     qword ptr [rbx+008h], 1
mov     qword ptr [rbx+010h], 0
mov     qword ptr [rbx+018h], 0
mov     qword ptr [rbx+020h], 0
mov     qword ptr [rbx+028h], 0
mov     qword ptr [rbx+030h], 0
mov     qword ptr [rbx+038h], 0
lea     rax, [rsp+02B40h]
mov     qword ptr [rbx+040h], rax
mov     qword ptr [rbx+048h], 0
mov     qword ptr [rbx+050h], 0
mov     qword ptr [rbx+058h], 0
mov     qword ptr [rbx+060h], 03a0038h
lea     rax, [rsp+02340h]
    mov     qword ptr [rsp+2000h], rax  ; lastParams[0]
    mov     qword ptr [rsp+2008h], rax  ; lastParams[1]
    lea     rax, [rsp+2000h]         ; rax = &lastParams



mov     qword ptr [rbx+068h], rax
mov     qword ptr [rbx+070h], 0
lea     rax, [rbx]
    ; cmdlineParam stack offset: 0x0080

    lea     rax, [rsp+02080h]        ; rax = &cmdlineParam
    mov     qword ptr [rsp+02080h], rax  ; cmdlineParam[0] = rax
    mov     qword ptr [rsp+02088h], rax  ; cmdlineParam[1] = rax
    lea     rax, [rsp+02080h]        ; rax = &cmdlineParam

mov     qword ptr [rbx+078h], rax

lea     rax, [rsp+0800h]
mov     qword ptr [rbx+080h], rax
mov     qword ptr [rbx+088h], 0
mov     qword ptr [rbx+090h], 0
mov     qword ptr [rbx+098h], 0
mov     qword ptr [rbx+0A0h], 0
mov     qword ptr [rbx+0A8h], 0
mov     qword ptr [rbx+0B0h], 0
mov     qword ptr [rbx+0B8h], 0
mov     qword ptr [rbx+0C0h], 0
mov     qword ptr [rbx+0C8h], 0
mov     qword ptr [rbx+0D0h], 0
mov     qword ptr [rbx+0D8h], 0
mov     qword ptr [rbx+0E0h], 0
mov     qword ptr [rbx+0E8h], 0
mov     qword ptr [rbx+0F0h], 0
mov     qword ptr [rbx+0F8h], 0
mov     qword ptr [rbx+0100h], 0
mov     qword ptr [rbx+0108h], 0
mov     qword ptr [rbx+0110h], 0
mov     qword ptr [rbx+0118h], 0
mov     qword ptr [rbx+0120h], 0
mov     qword ptr [rbx+0128h], 0
mov     qword ptr [rbx+0130h], 0
mov     qword ptr [rbx+0138h], 0
mov     qword ptr [rbx+0140h], 0
mov     qword ptr [rbx+0148h], 0
mov     qword ptr [rbx+0150h], 0
mov     qword ptr [rbx+0158h], 0
mov     qword ptr [rbx+0160h], 0
mov     qword ptr [rbx+0168h], 0
mov     qword ptr [rbx+0170h], 0
mov     qword ptr [rbx+0178h], 0
mov     qword ptr [rbx+0180h], 0
mov     qword ptr [rbx+0188h], 0
mov     qword ptr [rbx+0190h], 0
mov     qword ptr [rbx+0198h], 0
mov     qword ptr [rbx+01A0h], 0
mov     qword ptr [rbx+01A8h], 0
mov     qword ptr [rbx+01B0h], 0
mov     qword ptr [rbx+01B8h], 0
mov     qword ptr [rbx+01C0h], 0
mov     qword ptr [rbx+01C8h], 0
mov     qword ptr [rbx+01D0h], 0
mov     qword ptr [rbx+01D8h], 0
mov     qword ptr [rbx+01E0h], 0
mov     qword ptr [rbx+01E8h], 0
mov     qword ptr [rbx+01F0h], 0
mov     qword ptr [rbx+01F8h], 0
mov     qword ptr [rbx+0200h], 0
mov     qword ptr [rbx+0208h], 0
mov     qword ptr [rbx+0210h], 0
mov     qword ptr [rbx+0218h], 0
mov     qword ptr [rbx+0220h], 0
mov     qword ptr [rbx+0228h], 0
mov     qword ptr [rbx+0230h], 0
mov     qword ptr [rbx+0238h], 0
mov     qword ptr [rbx+0240h], 0
mov     qword ptr [rbx+0248h], 0
mov     qword ptr [rbx+0250h], 0
mov     qword ptr [rbx+0258h], 0
mov     qword ptr [rbx+0260h], 0
mov     qword ptr [rbx+0268h], 0
mov     qword ptr [rbx+0270h], 0
mov     qword ptr [rbx+0278h], 0
mov     qword ptr [rbx+0280h], 0
mov     qword ptr [rbx+0288h], 0
mov     qword ptr [rbx+0290h], 0
mov     qword ptr [rbx+0298h], 0
mov     qword ptr [rbx+02A0h], 0
mov     qword ptr [rbx+02A8h], 0
mov     qword ptr [rbx+02B0h], 0
mov     qword ptr [rbx+02B8h], 0
mov     qword ptr [rbx+02C0h], 0
mov     qword ptr [rbx+02C8h], 0
mov     qword ptr [rbx+02D0h], 0
mov     qword ptr [rbx+02D8h], 0
mov     qword ptr [rbx+02E0h], 0
mov     qword ptr [rbx+02E8h], 0
mov     qword ptr [rbx+02F0h], 0
mov     qword ptr [rbx+02F8h], 0
mov     qword ptr [rbx+0300h], 0
mov     qword ptr [rbx+0308h], 0
mov     qword ptr [rbx+0310h], 0
mov     qword ptr [rbx+0318h], 0
mov     qword ptr [rbx+0320h], 0
mov     qword ptr [rbx+0328h], 0
mov     qword ptr [rbx+0330h], 0
mov     qword ptr [rbx+0338h], 0
mov     qword ptr [rbx+0340h], 0
mov     qword ptr [rbx+0348h], 0
mov     qword ptr [rbx+0350h], 0
mov     qword ptr [rbx+0358h], 0
mov     qword ptr [rbx+0360h], 0
mov     qword ptr [rbx+0368h], 0
mov     qword ptr [rbx+0370h], 0
mov     qword ptr [rbx+0378h], 0
mov     qword ptr [rbx+0380h], 0
mov     qword ptr [rbx+0388h], 0
mov     qword ptr [rbx+0390h], 0
mov     qword ptr [rbx+0398h], 0
mov     qword ptr [rbx+03A0h], 0
mov     qword ptr [rbx+03A8h], 0
mov     qword ptr [rbx+03B0h], 0
mov     qword ptr [rbx+03B8h], 0
mov     qword ptr [rbx+03C0h], 0
mov     qword ptr [rbx+03C8h], 0
mov     qword ptr [rbx+03D0h], 0
mov     qword ptr [rbx+03D8h], 0
mov     qword ptr [rbx+03E0h], 0
mov     qword ptr [rbx+03E8h], 0
mov     qword ptr [rbx+03F0h], 0c58h
mov     qword ptr [rbx+03F8h], 0
mov     qword ptr [rbx+0400h], 0
mov     qword ptr [rbx+0408h], 0



    mov     r15, qword ptr [rsp+02000h+01130h]
    add rsp,02000h

    ; --- OBJECT_ATTRIBUTES ---
    mov     dword ptr [rsp+01020h], 030h

    ; --- PS_CREATE_INFO ---
    mov     qword ptr [rsp+01050h+0], 058h
    mov     byte ptr [rsp+1050+10h], 1

    ; --- allocate PS_ATTRIBUTE_LIST ---
    mov [rsp+01138h], rax
    lea rax, [rsp+0100h]

    mov     qword ptr [rsp+01138h], rax
    mov     rbx, rax

    ; Header total length
    mov     rax, 168
    mov     qword ptr [rbx+0], rax

    ; --- Attr 0: CLIENT_ID ---
    mov     qword ptr [rbx+8],  010003h
    mov     qword ptr [rbx+16], 10h
    lea     rax, [rsp+010A0h]
    mov     qword ptr [rbx+24], rax
    mov     qword ptr [rbx+32], 0

    ; --- Attr 1: IMAGE_INFO ---
    mov     qword ptr [rbx+40], 000006h
    mov     qword ptr [rbx+48], 40h
    lea     rax, [rsp+010B0h]
    mov     qword ptr [rbx+56], rax
    mov     qword ptr [rbx+64], 0

    ; --- Attr 2: IMAGE_NAME ---
    mov     qword ptr [rbx+72], 020005h
    movzx   rax, word ptr [rsp+0FC0h]
    mov     qword ptr [rbx+80], rax
    mov     rax, qword ptr [rsp+0FC0h+8]
    mov     qword ptr [rbx+88], rax
    mov     qword ptr [rbx+96], 0

    ; --- Attr 3: STD_HANDLE_INFO ---
    mov     qword ptr [rbx+104], 02000Ah
    mov     qword ptr [rbx+112], 8
    lea     rax, [rsp+01100h]
    mov     qword ptr [rbx+120], rax
    mov     qword ptr [rbx+128], 0

; --- Attr 4: MITIGATION_OPTIONS ---
; Policy alanı stack’te rsp + 0x1110’te
    lea     rax, [rsp+1110h]
    mov     word ptr [rax], 01000h
    mov     word ptr [rax+4], 0

    mov     qword ptr [rbx+136], 020010h      ; Attribute: Mitigation Policy
    mov     qword ptr [rbx+144], 8            ; Size = 8
    lea     rax, [rsp+1110h]
    mov     qword ptr [rbx+152], rax          ; Value = &Policy
    mov     qword ptr [rbx+160], 0


    mov     qword ptr [rbx+152], rax
    mov     qword ptr [rbx+160], 0

    ; --- call NtCreateUserProcess ---
    lea     rcx, [rsp+01120h]
    lea     rdx, [rsp+01128h]
    mov     r8d,  02000000h
    mov     r9d,  02000000h

    lea     rax, [rsp+01020h]
    mov     qword ptr [rsp+20h], rax
    lea     rax, [rsp+01020h]
    mov     qword ptr [rsp+28h], rax
    mov     dword ptr [rsp+30h], 0
    mov     dword ptr [rsp+38h], 0
    mov     rax, r15
    mov     qword ptr [rsp+40h], r15
    lea     rax, [rsp+01050h]
    mov     qword ptr [rsp+48h], rax
    mov     rax, qword ptr [rsp+01138h]
    mov     qword ptr [rsp+50h], rax


    mov     r10, rcx
    mov     eax, 0d1h
    push r14
    syscall
    pop r14

; MUTLAK SHELLCODE

main ENDP
END
