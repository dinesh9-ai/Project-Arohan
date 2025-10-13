org 0x7C00
bits 16

%define ENDL 0x0D, 0x0A 

start:
    jmp main



;To Print/Put data on Screen
;Params:
; - ds:si pints to string
puts:
    push si
    push ax


.loop:
    lodsd   ;loads next character into al
    or al, al ; verify next character is null
    jz .done

    mov ah, 0x0e
    mov bh, 0
    int 0x10
    jmp .loop


.done:
    pop ax
    pop si
    ret

main:

    ; Setup memory segments

    mov ax, 0       ;For copying the constant data
    mov dx, ax
    mov es, ax

    mov ss, ax
    mov si, 0x7C00  ;As it is a Stack works backwards:: To prevent overwriting of data

    mov si, message
    call puts

    hlt

.halt:
    jmp .halt

message: db 'Welcome to Project Arohan!!!', ENDL, 0

times 510-($-$$) db 0
dw 0AA55h