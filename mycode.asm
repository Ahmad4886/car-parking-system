.model small
.stack 100h
.data
menu db '*****************MENU*********************', 0Dh, 0Ah, '$'
menu1 db 'Press 1 for rikshw', 0Dh, 0Ah, '$'
menu2 db 'Press 2 for cars', 0Dh, 0Ah, '$'
menu3 db 'Press 3 for bus', 0Dh, 0Ah, '$'
menu4 db 'Press 4 to show the record', 0Dh, 0Ah, '$'
menu5 db 'Press 5 to delete the record', 0Dh, 0Ah, '$'
menu6 db 'Press 6 to exit', 0Dh, 0Ah, '$'
msg1 db 'Parking Is Full', 0Dh, 0Ah, '$'
msg2 db 'Wrong input', 0Dh, 0Ah, '$'
msg7 db 'The total amount is=','$'
msg8 db 'The total numbers of vehicles parked=','$'
msg9 db 'The total number of rikshws parked=','$'
msg10 db 'The total number of cars parked=','$'
msg11 db 'The total number of buses parked=','$'
msg12 db '***Record deleted successfully***', 0Dh, 0Ah, '$'
msg13 db 'Rickshaw is parked', 0Dh, 0Ah, '$'
msg14 db 'Car is parked', 0Dh, 0Ah, '$'
msg15 db 'Bus is parked', 0Dh, 0Ah, '$'
amount dw 0
count db 0
r db 0
c db 0
b db 0

.code
main proc
    mov ax, @data
    mov ds, ax

while_:   
    ; Menu
    mov dx, offset menu
    mov ah, 09h
    int 21h

    mov dx, offset menu1
    mov ah, 09h
    int 21h

    mov dx, offset menu2
    mov ah, 09h
    int 21h

    mov dx, offset menu3
    mov ah, 09h
    int 21h

    mov dx, offset menu4
    mov ah, 09h
    int 21h

    mov dx, offset menu5
    mov ah, 09h
    int 21h

    mov dx, offset menu6
    mov ah, 09h
    int 21h

    ; User input
    mov ah, 01h
    int 21h
    mov bl, al

    ; Compare user input
    cmp al, '1'
    je rikshw
    cmp al, '2'
    je car
    cmp al, '3'
    je bus
    cmp al, '4'
    je rec
    cmp al, '5'
    je del
    cmp al, '6'
    je end_

    mov dx, offset msg2
    mov ah, 09h
    int 21h
    jmp while_

rikshw:
    call rikshaw
    jmp while_

car:
    call caar
    jmp while_

bus:
    call buss
    jmp while_

rec:
    call recrd
    jmp while_

del:
    call delt
    jmp while_

end_:
    mov ah, 4ch
    int 21h

main endp

rikshaw proc
    cmp count, 8
    jge full_rikshaw
    mov ax, 200
    add amount, ax
    inc count
    inc r
    mov dx, offset msg13 ; "Rickshaw is parked"
    mov ah, 09h
    int 21h
    jmp end_rikshaw

full_rikshaw:
    mov dx, offset msg1 ; "Parking is full"
    mov ah, 09h
    int 21h

end_rikshaw:
    ret
rikshaw endp

caar proc
    cmp count, 8
    jge full_caar
    mov ax, 300
    add amount, ax
    inc count
    inc c
    mov dx, offset msg14 ; "Car is parked"
    mov ah, 09h
    int 21h
    jmp end_caar

full_caar:
    mov dx, offset msg1 ; "Parking is full"
    mov ah, 09h
    int 21h

end_caar:
    ret
caar endp

buss proc
    cmp count, 8
    jge full_buss
    mov ax, 400
    add amount, ax
    inc count
    inc b
    mov dx, offset msg15 ; "Bus is parked"
    mov ah, 09h
    int 21h
    jmp end_buss

full_buss:
    mov dx, offset msg1 ; "Parking is full"
    mov ah, 09h
    int 21h

end_buss:
    ret
buss endp

recrd proc
    ; Display total amount
    mov dx, offset msg7
    mov ah, 09h
    int 21h
    mov ax, amount
    call print_number ; Print total amount
    call newline      ; Move to the next line

    ; Display total vehicles parked
    mov dx, offset msg8
    mov ah, 09h
    int 21h
    mov al, count
    xor ah, ah         ; Clear upper byte
    call print_number ; Print total vehicles
    call newline      ; Move to the next line

    ; Display number of rikshaws
    mov dx, offset msg9
    mov ah, 09h
    int 21h
    mov al, r
    xor ah, ah         ; Clear upper byte
    call print_number ; Print rikshaw count
    call newline      ; Move to the next line

    ; Display number of cars
    mov dx, offset msg10
    mov ah, 09h
    int 21h
    mov al, c
    xor ah, ah         ; Clear upper byte
    call print_number ; Print car count
    call newline      ; Move to the next line

    ; Display number of buses
    mov dx, offset msg11
    mov ah, 09h
    int 21h
    mov al, b
    xor ah, ah         ; Clear upper byte
    call print_number ; Print bus count
    call newline      ; Move to the next line

    ret
recrd endp

delt proc
    ; Reset all counters and amounts
    mov amount, 0
    mov count, 0
    mov r, 0
    mov c, 0
    mov b, 0

    mov dx, offset msg12
    mov ah, 09h
    int 21h
    ret
delt endp

print_number proc
    ; Convert the number in AX to a string and print it
    push ax
    mov cx, 0
    mov bx, 10

convert_loop:
    xor dx, dx
    div bx
    push dx
    inc cx
    test ax, ax
    jnz convert_loop

print_loop:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop print_loop

    pop ax
    ret
print_number endp

newline proc
    ; Print a newline (CR + LF)
    mov ah, 02h
    mov dl, 0Dh ; Carriage return
    int 21h
    mov dl, 0Ah ; Line feed
    int 21h
    ret
newline endp

end main
