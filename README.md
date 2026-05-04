# Torres-post1-u8

## Arquitectura de Computadores — Unidad 8: Instrucciones de Cadena (Post-Contenido 1)

**Autor:** Torres  
**Materia:** Arquitectura de Computadores  
**Carrera:** Ingeniería de Sistemas  
**Año:** 2026

---

## Descripción del Laboratorio

Este laboratorio implementa programas en ensamblador x86 (NASM) que demuestran el uso de las **instrucciones de cadena** del procesador 8086/x86 en modo real:

- **`REP MOVSB`** — Copia de bloques de memoria byte a byte.
- **`REP MOVSW`** — Copia optimizada de bloques usando words (2 bytes por iteración).
- **`REPNE SCASB`** — Búsqueda de un carácter dentro de una cadena.
- **`REPE CMPSB`** — Comparación byte a byte de dos cadenas.

Todos los programas se compilan como archivos `.COM` y se ejecutan en **DOSBox** con **NASM**.

---

## Arquitectura de la Solución

### Instrucciones de Cadena x86

Las instrucciones de cadena operan sobre bloques de memoria usando los registros implícitos:

| Registro | Función |
|----------|---------|
| `SI` | Índice fuente (Source Index) — apunta a `DS:SI` |
| `DI` | Índice destino (Destination Index) — apunta a `ES:DI` |
| `CX` | Contador de repeticiones |
| `DF` | Direction Flag — 0=avance, 1=retroceso (se configura con `CLD`/`STD`) |

### Instrucciones Utilizadas

| Instrucción | Descripción | Registros Implícitos |
|-------------|-------------|----------------------|
| `MOVSB` | Copia byte de `DS:SI` a `ES:DI`, incrementa SI y DI | SI, DI |
| `MOVSW` | Copia word (2 bytes) de `DS:SI` a `ES:DI` | SI, DI |
| `SCASB` | Compara AL con `ES:DI`, incrementa DI | AL, DI |
| `CMPSB` | Compara `DS:SI` con `ES:DI`, incrementa ambos | SI, DI |

### Prefijos de Repetición

| Prefijo | Condición de Repetición | Uso Típico |
|---------|------------------------|------------|
| `REP` | Mientras CX > 0 | `MOVSB`, `MOVSW`, `STOSB` |
| `REPE` / `REPZ` | Mientras CX > 0 **y** ZF=1 | `CMPSB` (cadenas iguales) |
| `REPNE` / `REPNZ` | Mientras CX > 0 **y** ZF=0 | `SCASB` (buscar carácter) |

---

## Estructura del Repositorio

```
Torres-post1-u8/
├── post1.asm           # Paso 1: Copia de cadena con REP MOVSB
├── post1b.asm          # Paso 2: Copia optimizada con REP MOVSW
├── post1c.asm          # Paso 3: Búsqueda con REPNE SCASB
├── post1d.asm          # Paso 4: Comparación con REPE CMPSB
├── capturas/           # Capturas de pantalla de ejecución en DOSBox
│   ├── checkpoint1_compilacion.png
│   ├── checkpoint1_ejecucion.png
│   ├── checkpoint2_compilacion.png
│   ├── checkpoint2_ejecucion.png
│   ├── checkpoint3_compilacion.png
│   ├── checkpoint3_ejecucion.png
│   ├── checkpoint4_compilacion.png
│   └── checkpoint4_ejecucion.png
├── .gitignore
└── README.md
```

---

## Compilación y Ejecución

### Requisitos

- DOSBox 0.74 o superior
- NASM (instalado dentro de DOSBox)

### Comandos de Compilación

```bash
nasm -f bin post1.asm -o post1.com
nasm -f bin post1b.asm -o post1b.com
nasm -f bin post1c.asm -o post1c.com
nasm -f bin post1d.asm -o post1d.com
```

### Ejecución en DOSBox

```bash
# Montar directorio de trabajo
mount C: C:\ruta\al\proyecto
C:

# Ejecutar cada programa
post1.com
post1b.com
post1c.com
post1d.com
```

---

## Checkpoints

### Checkpoint 1 — Copia con REP MOVSB (`post1.asm`)

El programa `post1.com` copia 13 bytes de la cadena `"HOLA, MUNDO!"` desde el buffer `origen` al buffer `destino` usando la instrucción `REP MOVSB`. Luego muestra el resultado con `INT 21h` (función `09h`).

**Registros configurados:**
- `SI` = dirección de `origen`
- `DI` = dirección de `destino`
- `CX` = 13 (bytes a copiar)
- `DF` = 0 (avance hacia adelante con `CLD`)

**Compilación y ejecución:**

![Checkpoint 1 - Compilación](capturas/checkpoint1_compilacion.png)

**Resultado mostrando la cadena copiada:**

![Checkpoint 1 - Ejecución](capturas/checkpoint1_ejecucion.png)

---

### Checkpoint 2 — Copia Optimizada con REP MOVSW (`post1b.asm`)

El programa `post1b.com` realiza la misma copia pero de forma optimizada: usa `REP MOVSW` para copiar words (2 bytes por iteración) y un `MOVSB` adicional para el byte sobrante cuando la longitud es impar.

**Optimización:**
- 13 bytes = 6 words (12 bytes) + 1 byte sobrante
- `SHR CX, 1` divide CX entre 2 para obtener el número de words
- `AND AX, 1` verifica si hay un byte impar restante

**Compilación y ejecución:**

![Checkpoint 2 - Compilación](capturas/checkpoint2_compilacion.png)

**Resultado idéntico al Paso 1, verificando la correcta copia:**

![Checkpoint 2 - Ejecución](capturas/checkpoint2_ejecucion.png)

---

### Checkpoint 3 — Búsqueda con REPNE SCASB (`post1c.asm`)

El programa `post1c.com` busca el carácter `'d'` dentro de la cadena `"Arquitectura de Computadores"` usando `REPNE SCASB`. Si lo encuentra, muestra la posición (índice base-0); si no, muestra `"No encontrado."`.

**Funcionamiento de REPNE SCASB:**
- Compara `AL` con cada byte en `ES:DI`
- Avanza `DI` en cada iteración
- Se detiene cuando encuentra coincidencia (`ZF=1`) o `CX=0`
- La posición se calcula como: `DI - inicio_cadena - 1`

**Compilación mostrando búsqueda exitosa (carácter 'd' en posición 4):**

![Checkpoint 3 - Compilación](capturas/checkpoint3_compilacion.png)

**Ejecución con carácter inexistente mostrando "No encontrado.":**

![Checkpoint 3 - Ejecución](capturas/checkpoint3_ejecucion.png)

---

### Checkpoint 4 — Comparación con REPE CMPSB (`post1d.asm`)

El programa `post1d.com` compara dos pares de cadenas usando `REPE CMPSB`:

| Comparación | Cadena 1 | Cadena 2 | Resultado |
|-------------|----------|----------|-----------|
| Caso 1 | `"NASM x86"` | `"NASM x86"` | Iguales |
| Caso 2 | `"NASM x86"` | `"NASM ARM"` | Diferentes |

**Funcionamiento de REPE CMPSB:**
- Compara byte a byte `DS:SI` con `ES:DI`
- Avanza ambos índices en cada iteración
- Se detiene cuando encuentra diferencia (`ZF=0`) o `CX=0`
- En el Caso 2, se detiene en la posición 5 donde `'x'` ≠ `'A'`

**Compilación y ejecución mostrando ambos resultados:**

![Checkpoint 4 - Compilación](capturas/checkpoint4_compilacion.png)

**Ejecución verificando comparaciones:**

![Checkpoint 4 - Ejecución](capturas/checkpoint4_ejecucion.png)

---

## Conceptos Técnicos

### Direction Flag (DF) y CLD/STD

| Instrucción | Efecto | Dirección de Procesamiento |
|-------------|--------|---------------------------|
| `CLD` | DF = 0 | SI/DI incrementan (izquierda → derecha) |
| `STD` | DF = 1 | SI/DI decrementan (derecha → izquierda) |

### Flags Afectados por Instrucciones de Cadena

| Instrucción | Flags Afectados | Uso del Flag |
|-------------|-----------------|--------------|
| `MOVSB/W` | Ninguno | Solo copia datos |
| `SCASB` | ZF, CF, OF, SF, AF, PF | ZF=1 si AL == [ES:DI] |
| `CMPSB` | ZF, CF, OF, SF, AF, PF | ZF=1 si [DS:SI] == [ES:DI] |

### INT 21h — Funciones DOS Utilizadas

| Función (AH) | Descripción | Parámetros |
|---------------|-------------|------------|
| `02h` | Imprimir carácter | DL = carácter ASCII |
| `09h` | Imprimir cadena | DS:DX = dirección de cadena terminada en `$` |
| `4Ch` | Terminar programa | AL = código de retorno |

---

## Herramientas Utilizadas

- **NASM** — Netwide Assembler para compilación de código x86
- **DOSBox 0.74-3** — Emulador DOS para ejecución de programas .COM
- **Formato .COM** — Programas binarios planos con `ORG 100h`
