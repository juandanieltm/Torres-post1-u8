; post1.asm - Copia de cadena con REP MOVSB
; Arquitectura de Computadores - Unidad 8
; Autor: Torres
; Descripcion: Copia 13 bytes de la cadena "origen" a "destino"
;              usando REP MOVSB y muestra el resultado en pantalla.
; Compilar: nasm -f bin post1.asm -o post1.com
ORG 100h

section .data
  origen  db "HOLA, MUNDO!",0
  destino db 13 dup(0)
  msgCop  db "Copiado: $"
  crlf    db 0Dh,0Ah,"$"

section .text
start:
  ; Preparar ES = DS para que MOVSB use el mismo segmento
  mov ax, ds
  mov es, ax

  ; Configurar registros para la copia
  ; SI = direccion fuente (origen)
  ; DI = direccion destino (destino)
  ; CX = cantidad de bytes a copiar
  mov si, origen
  mov di, destino
  mov cx, 13
  cld                 ; DF=0: avance de baja a alta direccion
  rep movsb           ; Copiar CX bytes de DS:SI a ES:DI

  ; Mostrar el mensaje "Copiado: " seguido del contenido de destino
  mov ah, 09h
  mov dx, msgCop
  int 21h
  mov dx, destino
  int 21h
  mov dx, crlf
  int 21h

  ; Terminar programa y retornar al DOS
  mov ah, 4Ch
  xor al, al
  int 21h
