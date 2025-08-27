INCLUDE Irvine32.inc

.data
mainMenu BYTE 0Dh,0Ah,
          "===== String Encryption & Decryption =====",0Dh,0Ah,
          "1. XOR Cipher",0Dh,0Ah,
          "2. Caesar Cipher",0Dh,0Ah,
          "3. Exit",0Dh,0Ah,
          "Choose an option: ",0

subMenu BYTE 0Dh,0Ah,
          "1. Encrypt",0Dh,0Ah,
          "2. Decrypt",0Dh,0Ah,
          "Choose an option: ",0

promptStr BYTE "Enter text: ",0
promptKey BYTE "Enter numeric key: ",0
newline BYTE 0Dh,0Ah,0
origStr BYTE 100 DUP(0)
resultStr BYTE 100 DUP(0)
choice DWORD ?
subChoice DWORD ?
key DWORD ?

.code
main PROC
MainLoop:
    mov edx, OFFSET mainMenu
    call WriteString
    call ReadInt
    mov choice,eax

    cmp choice,3
    je ExitProgram

    mov edx, OFFSET subMenu
    call WriteString
    call ReadInt
    mov subChoice,eax

    mov edx, OFFSET promptStr
    call WriteString
    mov edx, OFFSET origStr
    mov ecx, SIZEOF origStr
    call ReadString

    mov edx, OFFSET promptKey
    call WriteString
    call ReadInt
    mov key,eax

    cmp choice,1
    je XORMenu
    cmp choice,2
    je CaesarMenu
    jmp MainLoop

XORMenu:
    cmp subChoice,1
    je XOR_Encrypt
    cmp subChoice,2
    je XOR_Decrypt
    jmp MainLoop

XOR_Encrypt:
    mov esi, OFFSET origStr
    mov edi, OFFSET resultStr
XOR_Encrypt_Loop:
    mov al,[esi]
    cmp al,0
    je XOR_Encrypt_Done
    xor al,byte ptr key
    mov [edi],al
    inc esi
    inc edi
    jmp XOR_Encrypt_Loop
XOR_Encrypt_Done:
    mov edx,OFFSET newline
    call WriteString
    mov edx,OFFSET resultStr
    call WriteString
    jmp MainLoop

XOR_Decrypt:
    jmp XOR_Encrypt ; XOR decrypt is same as encrypt

CaesarMenu:
    cmp subChoice,1
    je Caesar_Encrypt
    cmp subChoice,2
    je Caesar_Decrypt
    jmp MainLoop

Caesar_Encrypt:
    mov esi, OFFSET origStr
    mov edi, OFFSET resultStr
Caesar_Encrypt_Loop:
    mov al,[esi]
    cmp al,0
    je Caesar_Encrypt_Done
    add al,byte ptr key
    mov [edi],al
    inc esi
    inc edi
    jmp Caesar_Encrypt_Loop
Caesar_Encrypt_Done:
    mov edx,OFFSET newline
    call WriteString
    mov edx,OFFSET resultStr
    call WriteString
    jmp MainLoop

Caesar_Decrypt:
    mov esi, OFFSET origStr
    mov edi, OFFSET resultStr
Caesar_Decrypt_Loop:
    mov al,[esi]
    cmp al,0
    je Caesar_Decrypt_Done
    sub al,byte ptr key
    mov [edi],al
    inc esi
    inc edi
    jmp Caesar_Decrypt_Loop
Caesar_Decrypt_Done:
    mov edx,OFFSET newline
    call WriteString
    mov edx,OFFSET resultStr
    call WriteString
    jmp MainLoop

ExitProgram:
    mov edx,OFFSET newline
    call WriteString
    mov edx,OFFSET newline
    call WriteString
    exit
main ENDP
END main
