.model small
.stack 100h
.data

; ----------- SCREEN MESSAGES -----------

titleMsg db '          C Y B E R S A F E          $'
subTitle db '    PASSWORD & MESSAGE SECURITY SYSTEM $'
lineMsg db '+------------------------------------------+$'

menu1 db '  1. Password Strength Checker$'
menu2 db '  2. Encrypt Secret Message$'
menu3 db '  3. Decrypt Secret Message$'
menu4 db '  4. Cyber Security Quiz$'
menu5 db '  5. Exit Program$'

choiceMsg db '  Enter your choice: $'
invalidMsg db '  Invalid choice! Try again.$'

; ----------- PASSWORD MESSAGES -----------

passPrompt db '  Enter password: $'
weakMsg db '  Password Strength: WEAK$'
mediumMsg db '  Password Strength: MEDIUM$'
strongMsg db '  Password Strength: STRONG$'
passInfo db '  Use 8+ characters for a strong password.$'

; ----------- MESSAGE MESSAGES -----------

msgPrompt db '  Enter your message: $'
encryptedMsg db '  Encrypted Message: $'
decryptedMsg db '  Decrypted Message: $'

; ----------- QUIZ MESSAGES -----------

quizTitle db '       CYBER SECURITY QUIZ$'

q1 db '  Q1. Which is a strong password?$'
q1a db '  1. 123456  2. Abc@1234  3. password$'

q2 db '  Q2. What does HTTPS provide?$'
q2a db '  1. Security  2. Gaming  3. Music$'

q3 db '  Q3. What is phishing?$'
q3a db '  1. Programming  2. Fraud  3. Printing$'

answerMsg db '  Enter answer (1-3): $'
scoreMsg db '  Your Final Score: $'
outOfMsg db ' / 3$'

goodMsg db '  Excellent! All answers correct.$'
avgMsg db '  Good effort! Keep learning.$'
lowMsg db '  Learn more about cybersecurity.$'

; ----------- GENERAL MESSAGES -----------

pressMsg db '  Press any key to continue...$'
exitMsg db '  Thank you for using CyberSafe!$'

; ----------- VARIABLES -----------

choice db ?
mode db 0
score db 0

hasUpper db 0
hasLower db 0
hasDigit db 0
hasSpecial db 0

inputBuf db 61 dup(0)

.code

; MAIN PROGRAM

main proc

    mov ax, @data
    mov ds, ax

menu_loop:

    call clear_screen

    ; DISPLAY HEADER

    lea dx, lineMsg
    mov ah, 09h
    int 21h

    call newline

    lea dx, titleMsg
    mov ah, 09h
    int 21h

    call newline

    lea dx, subTitle
    mov ah, 09h
    int 21h

    call newline

    lea dx, lineMsg
    mov ah, 09h
    int 21h

    call newline
    call newline

    ; DISPLAY MENU

    lea dx, menu1
    mov ah, 09h
    int 21h

    call newline

    lea dx, menu2
    mov ah, 09h
    int 21h

    call newline

    lea dx, menu3
    mov ah, 09h
    int 21h

    call newline

    lea dx, menu4
    mov ah, 09h
    int 21h

    call newline

    lea dx, menu5
    mov ah, 09h
    int 21h

    call newline
    call newline

    lea dx, lineMsg
    mov ah, 09h
    int 21h

    call newline

    lea dx, choiceMsg
    mov ah, 09h
    int 21h

    mov ah, 01h
    int 21h

    mov choice, al

    call newline

    cmp choice, '1'
    je password_check

    cmp choice, '2'
    je encryption

    cmp choice, '3'
    je decryption

    cmp choice, '4'
    je security_quiz

    cmp choice, '5'
    je exit_program

    lea dx, invalidMsg
    mov ah, 09h
    int 21h

    call wait_key
    jmp menu_loop

; 1. PASSWORD STRENGTH CHECKER

password_check:

    call clear_screen

    lea dx, titleMsg
    mov ah, 09h
    int 21h

    call newline
    call newline

    lea dx, passInfo
    mov ah, 09h
    int 21h

    call newline
    call newline

    lea dx, passPrompt
    mov ah, 09h
    int 21h

    call read_line

    ; RESET ALL FLAGS

    mov hasUpper, 0
    mov hasLower, 0
    mov hasDigit, 0
    mov hasSpecial, 0

    lea si, inputBuf
    mov di, 0

check_loop:

    mov al, [si]

    cmp al, 0
    je check_result

    inc di

    ; CHECK UPPERCASE

    cmp al, 'A'
    jb check_lower

    cmp al, 'Z'
    ja check_lower

    mov hasUpper, 1
    jmp next_char

check_lower:

    ; CHECK LOWERCASE

    cmp al, 'a'
    jb check_digit

    cmp al, 'z'
    ja check_digit

    mov hasLower, 1
    jmp next_char

check_digit:

    ; CHECK DIGITS

    cmp al, '0'
    jb check_special

    cmp al, '9'
    ja check_special

    mov hasDigit, 1
    jmp next_char

check_special:

    ; SPECIAL CHARACTERS

    mov hasSpecial, 1

next_char:

    inc si
    jmp check_loop

check_result:

    xor ax, ax

    mov al, hasUpper
    add al, hasLower
    add al, hasDigit
    add al, hasSpecial

    ; STRONG PASSWORD

    cmp di, 8
    jb check_medium

    cmp al, 4
    je strong_password

check_medium:

    ; MEDIUM PASSWORD

    cmp di, 6
    jb weak_password

    cmp al, 2
    jb weak_password

    lea dx, mediumMsg
    jmp show_password

strong_password:

    lea dx, strongMsg
    jmp show_password

weak_password:

    lea dx, weakMsg

show_password:

    mov ah, 09h
    int 21h

    call newline
    call wait_key

    jmp menu_loop

; 2. MESSAGE ENCRYPTION
; CAESAR CIPHER +3

encryption:

    call clear_screen

    lea dx, titleMsg
    mov ah, 09h
    int 21h

    call newline
    call newline

    lea dx, msgPrompt
    mov ah, 09h
    int 21h

    call read_line

    mov mode, 0

    call caesar_cipher

    lea dx, encryptedMsg
    mov ah, 09h
    int 21h

    call print_buffer

    call newline
    call wait_key

    jmp menu_loop

; 3. MESSAGE DECRYPTION
; CAESAR CIPHER -3

decryption:

    call clear_screen

    lea dx, titleMsg
    mov ah, 09h
    int 21h
    call newline
    call newline
    lea dx, msgPrompt
    mov ah, 09h
    int 21h

    call read_line
    mov mode, 1
    call caesar_cipher
    lea dx, decryptedMsg
    mov ah, 09h
    int 21h
    call print_buffer
    call newline
    call wait_key
    jmp menu_loop

; 4. SECURITY QUIZ

security_quiz:

    call clear_screen

    mov score, 0

    lea dx, quizTitle
    mov ah, 09h
    int 21h

    call newline
    call newline

    ; QUESTION 1

    lea dx, q1
    mov ah, 09h
    int 21h

    call newline

    lea dx, q1a
    mov ah, 09h
    int 21h

    call newline

    lea dx, answerMsg
    mov ah, 09h
    int 21h

    call get_answer

    cmp al, '2'
    jne question_two

    inc score

question_two:

    call newline
    call newline

    ; QUESTION 2

    lea dx, q2
    mov ah, 09h
    int 21h

    call newline

    lea dx, q2a
    mov ah, 09h
    int 21h

    call newline

    lea dx, answerMsg
    mov ah, 09h
    int 21h

    call get_answer

    cmp al, '1'
    jne question_three

    inc score

question_three:

    call newline
    call newline

    ; QUESTION 3

    lea dx, q3
    mov ah, 09h
    int 21h

    call newline

    lea dx, q3a
    mov ah, 09h
    int 21h

    call newline

    lea dx, answerMsg
    mov ah, 09h
    int 21h

    call get_answer

    cmp al, '2'
    jne show_score
    inc score

show_score:

    call newline
    call newline

    lea dx, scoreMsg
    mov ah, 09h
    int 21h

    mov dl, score
    add dl, '0'

    mov ah, 02h
    int 21h

    lea dx, outOfMsg
    mov ah, 09h
    int 21h

    call newline
    call newline

    cmp score, 3
    je excellent

    cmp score, 2
    jae average

    lea dx, lowMsg
    jmp quiz_result

excellent:

    lea dx, goodMsg
    jmp quiz_result

average:

    lea dx, avgMsg

quiz_result:

    mov ah, 09h
    int 21h

    call newline
    call wait_key

    jmp menu_loop

exit_program:

    call clear_screen

    lea dx, exitMsg
    mov ah, 09h
    int 21h

    mov ax, 4C00h
    int 21h

main endp

; MODE 0 = ENCRYPT
; MODE 1 = DECRYPT

caesar_cipher proc

    lea si, inputBuf

cipher_loop:

    mov al, [si]
    cmp al, 0
    je cipher_done

    ; CHECK UPPERCASE

    cmp al, 'A'
    jb cipher_next

    cmp al, 'Z'
    jbe upper_case

    ; CHECK LOWERCASE

    cmp al, 'a'
    jb cipher_next
    cmp al, 'z'
    ja cipher_next
    jmp lower_case

upper_case:

    cmp mode, 0
    jne upper_decrypt
    add al, 3
    cmp al, 'Z'
    jbe store_char
    sub al, 26
    jmp store_char

upper_decrypt:

    sub al, 3
    cmp al, 'A'
    jae store_char
    add al, 26
    jmp store_char

lower_case:

    cmp mode, 0
    jne lower_decrypt
    add al, 3
    cmp al, 'z'
    jbe store_char
    sub al, 26
    jmp store_char

lower_decrypt:

    sub al, 3
    cmp al, 'a'
    jae store_char
    add al, 26

store_char:
    mov [si], al
cipher_next:

    inc si
    jmp cipher_loop

cipher_done:
    ret

caesar_cipher endp

; PROCEDURE 2: READ STRING

read_line proc

    lea si, inputBuf
    xor cx, cx

read_loop:

    mov ah, 01h
    int 21h

    cmp al, 13
    je read_done

    ; BACKSPACE CHECK

    cmp al, 8
    jne normal_char
    cmp cx, 0
    je read_loop
    dec cx
    dec si
    mov dl, 8
    mov ah, 02h
    int 21h
    mov dl, ' '
    int 21h
    mov dl, 8
    int 21h
    jmp read_loop

normal_char:

    cmp cx, 60
    jae read_loop
    mov [si], al
    inc si
    inc cx
    jmp read_loop

read_done:

    mov byte ptr [si], 0
    call newline
    ret
read_line endp

; PROCEDURE 3: PRINT INPUT BUFFER

print_buffer proc

    lea si, inputBuf

print_loop:

    mov dl, [si]
    cmp dl, 0
    je print_done
    mov ah, 02h
    int 21h
    inc si
    jmp print_loop

print_done:
    ret
print_buffer endp

; PROCEDURE 4: CLEAR SCREEN

clear_screen proc

    mov ax, 0600h
    mov bh, 1Fh
    mov cx, 0000h
    mov dx, 329Eh
    int 10h

    ; SET CURSOR TO TOP LEFT

    mov ah, 02h
    mov bh, 0
    mov dx, 0000h
    int 10h
    ret

clear_screen endp

; PROCEDURE 5: NEW LINE

newline proc

    mov ah, 02h
    mov dl, 13
    int 21h
    mov dl, 10
    int 21h
    ret

newline endp

; PROCEDURE 6: WAIT FOR KEY

wait_key proc

    call newline
    lea dx, pressMsg
    mov ah, 09h
    int 21h
    mov ah, 08h
    int 21h
    ret

wait_key endp

; PROCEDURE 7: READ QUIZ ANSWER

get_answer proc

    mov ah, 01h
    int 21h
    mov bl, al
    ; CONSUME ENTER KEY
    mov ah, 08h
    int 21h
    mov al, bl
    ret
    
get_answer endp
end main