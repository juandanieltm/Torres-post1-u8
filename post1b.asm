; post1b.asm - Copia optimizada con REP MOVSW
; Arquitectura de Computadores - Unidad 8
; Autor: Torres
; Descripcion: Copia la cadena "origen" a "destino" usando REP MOVSW
;              para el grueso de la copia (words de 2 bytes) y un
;              MOVSB adicional para el byte sobrante si la longitud
;              es impar (13 bytes = 6 words + 1 byte).
; Compilar: nasm -f bin post1b.asm -o post1b.com
ORG 100h

section .data
  origen  db "HOLA, MUNDO!",0
  destino db 13 dup(0)
  msgCop  db "Copiado: $"
  crlf    db 0Dh,0Ah,"$"

section .text
start:
  ; Preparar ES = DS para operaciones de cadena
  mov ax, ds
  mov es, ax

  ; Configurar registros fuente y destino
  mov si, origen
  mov di, destino
  mov cx, 13          ; longitud total en bytes
  cld                 ; DF=0: avance hacia adelante

  ; Guardar longitud original en AX para verificar paridad
  mov ax, cx
  shr cx, 1           ; CX = 13 / 2 = 6 words
  rep movsw           ; Copiar 6 words (12 bytes)

  ; Verificar si habia un byte impar sobrante
  and ax, 1           ; 13 AND 1 = 1 (impar)
  jz  .fin
  movsb               ; Copiar el byte sobrante (posicion 13)

.fin:
  ; Mostrar el resultado de la copia
  mov ah, 09h
  mov dx, msgCop
  int 21h
  mov dx, destino
  int 21h
  mov dx, crlf
  int 21h

  ; Terminar programa
  mov ah, 4Ch
  xor al, al
  int 21h
