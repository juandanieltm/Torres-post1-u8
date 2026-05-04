; post1d.asm - REPE CMPSB: comparar cadenas
; Arquitectura de Computadores - Unidad 8
; Autor: Torres
; Descripcion: Compara dos pares de cadenas usando REPE CMPSB.
;              Caso 1: cad1 vs cad2 (identicas) -> "Iguales."
;              Caso 2: cad1 vs cad3 (diferentes) -> "Diferentes."
;              REPE CMPSB compara byte a byte DS:SI con ES:DI
;              mientras sean iguales (ZF=1) y CX>0.
; Compilar: nasm -f bin post1d.asm -o post1d.com
ORG 100h

section .data
  cad1    db "NASM x86",0
  cad2    db "NASM x86",0
  cad3    db "NASM ARM",0
  msgIg   db "Iguales.$"
  msgDif  db "Diferentes.$"
  crlf    db 0Dh,0Ah,"$"

section .text
start:
  ; Preparar ES = DS para comparaciones en el mismo segmento
  mov ax, ds
  mov es, ax

  ; ---- Caso 1: comparar cad1 vs cad2 (deben ser iguales) ----
  mov si, cad1        ; DS:SI = primera cadena
  mov di, cad2        ; ES:DI = segunda cadena
  mov cx, 8           ; comparar 8 caracteres
  cld                 ; DF=0: avance hacia adelante
  repe cmpsb          ; comparar mientras sean iguales
  je  .iguales1       ; ZF=1 -> todas iguales

  ; Si son diferentes
  mov ah, 09h
  mov dx, msgDif
  int 21h
  jmp .caso2

.iguales1:
  ; Mostrar "Iguales."
  mov ah, 09h
  mov dx, msgIg
  int 21h

.caso2:
  ; Salto de linea entre resultados
  mov ah, 09h
  mov dx, crlf
  int 21h

  ; ---- Caso 2: comparar cad1 vs cad3 (deben ser diferentes) ----
  ; cad1 = "NASM x86", cad3 = "NASM ARM"
  ; Difieren en posicion 5: 'x' vs 'A'
  mov si, cad1        ; DS:SI = primera cadena
  mov di, cad3        ; ES:DI = tercera cadena
  mov cx, 8           ; comparar 8 caracteres
  cld
  repe cmpsb          ; comparar mientras sean iguales
  je  .iguales2       ; ZF=1 -> todas iguales

  ; Si son diferentes
  mov ah, 09h
  mov dx, msgDif
  int 21h
  jmp .fin

.iguales2:
  mov ah, 09h
  mov dx, msgIg
  int 21h

.fin:
  ; Salto de linea final
  mov ah, 09h
  mov dx, crlf
  int 21h

  ; Terminar programa
  mov ah, 4Ch
  xor al, al
  int 21h
