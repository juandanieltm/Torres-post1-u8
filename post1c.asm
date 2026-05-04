; post1c.asm - REPNE SCASB: buscar caracter en cadena
; Arquitectura de Computadores - Unidad 8
; Autor: Torres
; Descripcion: Busca el caracter 'd' dentro de la cadena
;              "Arquitectura de Computadores" usando REPNE SCASB.
;              Si lo encuentra, muestra la posicion (indice base-0).
;              Si no, muestra "No encontrado."
; Compilar: nasm -f bin post1c.asm -o post1c.com
ORG 100h

section .data
  cadena  db "Arquitectura de Computadores",0
  longCad equ 29         ; longitud sin el nulo

  msgHall db "Hallado en posicion: $"
  msgNoH  db "No encontrado.$"
  crlf    db 0Dh,0Ah,"$"

section .text
start:
  ; Preparar ES = DS para que SCASB busque en el segmento de datos
  mov ax, ds
  mov es, ax

  ; Configurar la busqueda
  ; DI = inicio de la cadena donde buscar
  ; AL = caracter a buscar ('d')
  ; CX = longitud maxima de busqueda
  mov di, cadena
  mov al, "d"         ; caracter a buscar
  mov cx, longCad
  cld                 ; DF=0: avance hacia adelante
  repne scasb         ; Buscar AL en ES:DI, avanzar mientras no coincida
  jne .noHallado      ; ZF=0 al terminar -> no encontrado

  ; Calcular la posicion: DI actual - inicio - 1
  ; (DI queda apuntando al byte siguiente al encontrado)
  mov bx, di
  sub bx, cadena
  dec bx              ; posicion base-0

  ; Mostrar mensaje con la posicion encontrada
  mov ah, 09h
  mov dx, msgHall
  int 21h
  ; Convertir BX a ASCII e imprimir (posicion 0-9 para simplificar)
  mov dl, bl
  add dl, 30h         ; convertir digito a caracter ASCII
  mov ah, 02h
  int 21h
  mov ah, 09h
  mov dx, crlf
  int 21h
  jmp .fin

.noHallado:
  ; Mostrar mensaje de no encontrado
  mov ah, 09h
  mov dx, msgNoH
  int 21h

.fin:
  ; Terminar programa
  mov ah, 4Ch
  xor al, al
  int 21h
