# ⚡7️⃣ TikTok · Convertidor binario a 7 segmentos (0-F) en VHDL con la Tang Nano 1K (FPGA)

![VHDL](https://img.shields.io/badge/VHDL-2008-00599C?style=for-the-badge)
![GOWIN](https://img.shields.io/badge/GOWIN-FPGA_Designer-007BFF?style=for-the-badge)
![Tang Nano 1K](https://img.shields.io/badge/Tang_Nano-1K-FF8C00?style=for-the-badge)
![FPGA](https://img.shields.io/badge/FPGA-GW1NZ--LV1-0A1F44?style=for-the-badge)
![Licencia](https://img.shields.io/badge/Licencia-MIT-green?style=for-the-badge)

> **Mini proyecto en donde la FPGA Tang Nano 1K convierte un número binario de 4 bits en un dígito visible en un display de 7 segmentos (0 a 9 y A a F).**
> Un solo número de 4 bits entra por interruptores DIP y el dígito se ve en el display 5161AS — sin Arduino, sin microcontrolador, solo lógica programable.

---

## ✨ ¿Qué hace?

Convierte un número binario de 4 bits en el patrón de segmentos que enciende el dígito correcto en el display.

| Señal | Bits | Valores |
| :--- | :---: | :--- |
| **A** (número de entrada) | 4 | 0 a 15 (0-F en hexadecimal) |
| **SEG** (segmentos a–g) | 7 | un bit por segmento: `1` = encendido |

Ejemplo: **A = `1010` (10 en decimal, A en hexadecimal)**. El display muestra la **A**: se encienden los segmentos a, b, c, e, f y g, y queda apagado solo el segmento d. En binario, SEG = `1110111`.

El display es el **5161AS, de cátodo común**: los pines comunes van a GND y cada segmento se enciende con un `1`. No hay reloj: es pura lógica combinacional, como el sumador.

---

## 🧰 Materiales

| Cant. | Componente |
| :---: | :--- |
| 1 | Tang Nano 1K · **Sipeed, chip GW1NZ-LV1QN48C6/I5** |
| 1 | Protoboard |
| 1 | Display de 7 segmentos **5161AS** (cátodo común) |
| 1 | Interruptor DIP de 8 posiciones (se usan 4) |
| 7 | Resistencias 220 Ω (una en serie con cada segmento) |
| 4 | Resistencias 10 kΩ (pull-down de cada entrada) |
| — | Cables Dupont / jumpers |
| 1 | Cable USB-C (alimenta y programa la tarjeta) |
| 1 | Computadora con **GOWIN FPGA Designer** |

> ⚡ **Todo es lógica de 3.3 V (LVCMOS33).** No conectes 5 V a los pines de la FPGA.
>
> Las resistencias de 220 Ω y 10 kΩ son valores típicos que funcionan bien a 3.3 V.
>
> ⚠️ **Una resistencia de 220 Ω por segmento, en serie con cada segmento.** No pongas una sola resistencia en el común: con una sola, los segmentos comparten la corriente y solo se encienden los dos de menor voltaje (con la entrada en 0 se ve un 7 en lugar de un 0).

---

## 🔌 Diagrama de conexión

### El display 5161AS (cátodo común)

Pines físicos del display, visto de frente (pines 1–5 abajo, 6–10 arriba):

| Pin del display | Segmento | Pin Tang Nano 1K | Conexión |
| :---: | :---: | :---: | :--- |
| 1 | e | **22** | Resistencia 220 Ω en serie |
| 2 | d | **18** | Resistencia 220 Ω en serie |
| 3 | COMÚN | — | Directo a **GND** (sin resistencia) |
| 4 | c | **17** | Resistencia 220 Ω en serie |
| 5 | DP (punto decimal) | — | Sin conectar |
| 6 | b | **16** | Resistencia 220 Ω en serie |
| 7 | a | **15** | Resistencia 220 Ω en serie |
| 8 | COMÚN | — | Directo a **GND** (sin resistencia) |
| 9 | f | **23** | Resistencia 220 Ω en serie |
| 10 | g | **24** | Resistencia 220 Ω en serie |

### Las entradas (los mismos 4 interruptores del sumador)

| Señal | Pin Tang Nano 1K | Conexión |
| :---: | :---: | :---: |
| `A[0]` | **19** | DIP 1 → 3.3 V · pull-down 10 kΩ a GND |
| `A[1]` | **20** | DIP 2 → 3.3 V · pull-down 10 kΩ a GND |
| `A[2]` | **34** | DIP 3 → 3.3 V · pull-down 10 kΩ a GND |
| `A[3]` | **35** | DIP 4 → 3.3 V · pull-down 10 kΩ a GND |

`A[0]` es el bit menos significativo. Las cuatro entradas están juntas en el **header derecho** (lado del 19/20) y las siete salidas juntas en el **header izquierdo** (lado del 22/23).

### Esquema

```
                  Tang Nano 1K
              GW1NZ-LV1QN48C6/I5
             ┌───────────────────┐
  3V3 ──┬───►│ DIP 1 ──► pin 19  │ A[0]  (bit menos significativo)
        ├───►│ DIP 2 ──► pin 20  │ A[1]
        ├───►│ DIP 3 ──► pin 34  │ A[2]
        └───►│ DIP 4 ──► pin 35  │ A[3]
             │                   │
  GND ──┬───►│ pull-down 10k x4  │
        │    │                   │
        │    │ pin 15 ──► 220Ω ─►│ display pin 7  (a)
        │    │ pin 16 ──► 220Ω ─►│ display pin 6  (b)
        │    │ pin 17 ──► 220Ω ─►│ display pin 4  (c)
        │    │ pin 18 ──► 220Ω ─►│ display pin 2  (d)
        │    │ pin 22 ──► 220Ω ─►│ display pin 1  (e)
        │    │ pin 23 ──► 220Ω ─►│ display pin 9  (f)
        │    │ pin 24 ──► 220Ω ─►│ display pin 10 (g)
        │    │                   │
        └───►│ display pines 3 y 8 (COMÚN) ─► GND
             └───────────────────┘

        DIP cerrado = 1 (3.3 V)  ·  DIP abierto = 0 (pull-down)
        Segmento encendido = 1  ·  Segmento apagado = 0
```

### ¿Por qué pull-down de 10 kΩ?

Sin ella, con el interruptor abierto el pin queda flotando y la FPGA puede leer 1 o 0 al azar. Con la pull-down a GND, abierto = 0 seguro y cerrado = 1 (3.3 V).

### Notas de los pines

- **El pin 22 es SSPI** (pin de configuración de doble propósito). Hay que tener activado **Project → Configuration → Dual-Purpose Pin → "Use SSPI as regular IO"** antes de correr Place & Route. No actives "Use JTAG as regular IO": si se programa con esa opción, el programador deja de detectar la FPGA.
- **Los pines 32 y 33 del FPGA no salen al header de la Tang Nano 1K**, así que no se usan en este diseño (tampoco en el archivo CST).
- Los pines 27, 28, 29, 30 y 31 quedan libres; el 30 y 31 (MSPI) ya no se usan aquí.

---

## 🧠 ¿Cómo funciona el convertidor?

El display tiene 7 segmentos (a, b, c, d, e, f, g). Cada dígito es una combinación de segmentos encendidos. El código es un `case`: según el valor de A, la salida SEG toma el patrón del dígito.

El orden de los bits es **SEG(6)=a, SEG(5)=b, SEG(4)=c, SEG(3)=d, SEG(2)=e, SEG(1)=f, SEG(0)=g**. Se lee de izquierda a derecha como a, b, c, d, e, f, g.

| Dígito | A (binario) | SEG (a b c d e f g) | Segmentos encendidos |
| :---: | :---: | :---: | :--- |
| **0** | `0000` | `1111110` | a, b, c, d, e, f |
| **1** | `0001` | `0110000` | b, c |
| **2** | `0010` | `1101101` | a, b, d, e, g |
| **3** | `0011` | `1111001` | a, b, c, d, g |
| **4** | `0100` | `0110011` | b, c, f, g |
| **5** | `0101` | `1011011` | a, c, d, f, g |
| **6** | `0110` | `1011111` | a, c, d, e, f, g |
| **7** | `0111` | `1110000` | a, b, c |
| **8** | `1000` | `1111111` | a, b, c, d, e, f, g |
| **9** | `1001` | `1111011` | a, b, c, d, f, g |
| **A** | `1010` | `1110111` | a, b, c, e, f, g |
| **b** | `1011` | `0011111` | c, d, e, f, g |
| **C** | `1100` | `1001110` | a, d, e, f |
| **d** | `1101` | `0111101` | b, c, d, e, g |
| **E** | `1110` | `1001111` | a, d, e, f, g |
| **F** | `1111` | `1000111` | a, e, f, g |

Dos ejemplos para leer la tabla:

- **El 0 es `1111110`**: se encienden seis segmentos (a, b, c, d, e, f) y la g queda apagada, porque el 0 no lleva el segmento del centro.
- **El 1 es `0110000`**: solo se encienden la b y la c, los dos segmentos de la derecha.

Si el valor no es ninguno de los 16, el `when others` apaga todos los segmentos (`0000000`).

---

## 💻 Crear el proyecto en GOWIN

### Requisitos

- **GOWIN FPGA Designer** (versión Education)
- **GOWIN Programmer 1.9.11.03** (viene con el Designer)
- Cable USB-C y la Tang Nano 1K conectada

### Pasos

1. En GOWIN FPGA Designer: **File > New > FPGA Design Project**.
2. Nombre del proyecto: `siete segmentos proy`.
3. Dispositivo: Series **GW1NZ**, Device **GW1NZ-1**, Part Number **GW1NZ-LV1QN48C6/I5**, Package **QFN48**.
4. Crea el archivo VHDL: clic derecho en el proyecto > **New > VHDL File**, nombre `siete seg`, y pega el código de [`siete_seg.vhd`](siete_seg.vhd).
5. Crea el archivo de restricciones: clic derecho en el proyecto > **New > Physical Constraints File**, nombre `siete seg`, y pega el contenido de [`siete_seg.cst`](siete_seg.cst).
6. Activa **Project → Configuration → Dual-Purpose Pin → "Use SSPI as regular IO"** (el pin 22 lo necesita).
7. Dale a **Synthesize** y luego a **Place & Route**.
8. Abre **Tools > Programmer**. Cable: **USB Debugger A**, frecuencia 2.5 MHz.
9. Operación: **SRAM Program** y dale a **Program**. Debe decir **Finished** en menos de 2 segundos.

> ⚠️ **SRAM Program es volátil:** el diseño queda corriendo mientras la tarjeta tenga energía. Si la apagas, se borra y hay que programarla de nuevo. Para que quede guardado al apagar, usa la operación de programar la flash del mismo programador.

---

## 💾 Código

El código completo está en [`siete_seg.vhd`](siete_seg.vhd) y los pines en [`siete_seg.cst`](siete_seg.cst).

```vhdl
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bin2seg is
    Port (
        A   : in  STD_LOGIC_VECTOR(3 downto 0);
        SEG : out STD_LOGIC_VECTOR(6 downto 0)
    );
end bin2seg;

architecture Behavioral of bin2seg is
begin
    process(A)
    begin
        case A is
            when "0000" => SEG <= "1111110"; -- 0
            when "0001" => SEG <= "0110000"; -- 1
            when "0010" => SEG <= "1101101"; -- 2
            when "0011" => SEG <= "1111001"; -- 3
            when "0100" => SEG <= "0110011"; -- 4
            when "0101" => SEG <= "1011011"; -- 5
            when "0110" => SEG <= "1011111"; -- 6
            when "0111" => SEG <= "1110000"; -- 7
            when "1000" => SEG <= "1111111"; -- 8
            when "1001" => SEG <= "1111011"; -- 9
            when "1010" => SEG <= "1110111"; -- A
            when "1011" => SEG <= "0011111"; -- b
            when "1100" => SEG <= "1001110"; -- C
            when "1101" => SEG <= "0111101"; -- d
            when "1110" => SEG <= "1001111"; -- E
            when "1111" => SEG <= "1000111"; -- F
            when others => SEG <= "0000000"; -- apagado
        end case;
    end process;
end Behavioral;
```

Los pines, en `siete_seg.cst`:

```
IO_LOC "A[0]" 19;    IO_LOC "A[1]" 20;
IO_LOC "A[2]" 34;    IO_LOC "A[3]" 35;
IO_LOC "SEG[6]" 15;  -- a
IO_LOC "SEG[5]" 16;  -- b
IO_LOC "SEG[4]" 17;  -- c
IO_LOC "SEG[3]" 18;  -- d
IO_LOC "SEG[2]" 22;  -- e (SSPI)
IO_LOC "SEG[1]" 23;  -- f
IO_LOC "SEG[0]" 24;  -- g
-- Estándar eléctrico en los once pines: LVCMOS33 (lógica de 3.3 V)
```

El código dice **qué** hace el circuito; el CST dice **dónde** vive cada bit en la tarjeta.

---

## 🧪 La prueba

Con los cuatro interruptores del DIP se forma el número A (A[0] es el bit menos significativo). Mueve los interruptores y el display muestra el dígito:

| A[3] A[2] A[1] A[0] | Valor | Dígito en el display |
| :---: | :---: | :---: |
| 0 0 0 0 | 0 | **0** |
| 0 0 0 1 | 1 | **1** |
| 0 0 1 0 | 2 | **2** |
| 0 0 1 1 | 3 | **3** |
| 0 1 0 0 | 4 | **4** |
| 0 1 0 1 | 5 | **5** |
| 0 1 1 0 | 6 | **6** |
| 0 1 1 1 | 7 | **7** |
| 1 0 0 0 | 8 | **8** |
| 1 0 0 1 | 9 | **9** |
| 1 0 1 0 | 10 | **A** |
| 1 0 1 1 | 11 | **b** |
| 1 1 0 0 | 12 | **C** |
| 1 1 0 1 | 13 | **d** |
| 1 1 1 0 | 14 | **E** |
| 1 1 1 1 | 15 | **F** |

---

## 🛠️ Solución de problemas

| Problema | Causa probable | Solución |
| :--- | :--- | :--- |
| Con la entrada en 0 solo prenden 2 segmentos (se ve un 7) | La resistencia está en el común, no una por segmento | Pon **una resistencia de 220 Ω en serie con cada segmento** (7 en total) y los comunes directo a GND |
| El segmento e no enciende nunca | El pin 22 es SSPI y no está activado como GPIO | Activa **"Use SSPI as regular IO"** en Project → Configuration → Dual-Purpose Pin y vuelve a correr Place & Route |
| El programador dice "Gowin Device not found" | Se programó con "Use JTAG as regular IO" activado | **Presiona el botón B (KEY_B) mientras programas** para que el programador detecte la FPGA; luego desmarca JTAG como IO, deja solo SSPI, vuelve a correr Place & Route y reprograma |
| Error de pines al sintetizar (pines 32 o 33) | Esos pines no salen al header | No uses los pines 32 ni 33: no están en el header de la Tang Nano 1K |
| Al apagar la tarjeta se borra el diseño | SRAM Program es volátil | Programa de nuevo, o programa la flash |
| El display muestra un dígito distinto al esperado | Un interruptor flotando o un cable cruzado | Revisa las **pull-down de 10 kΩ** en A[0]–A[3] y que cada segmento vaya a su pin: a=15, b=16, c=17, d=18, e=22, f=23, g=24 |
| El programador no encuentra el cable | Cable o driver | Revisa el USB-C, que el cable sea **USB Debugger A**, y los drivers de GOWIN |
| El diseño no hace nada al programar | Falta un archivo en el proyecto | Revisa que `siete_seg.vhd` y `siete_seg.cst` estén en el árbol del proyecto |

---

## 🚀 Ideas para ampliarlo

Los siguientes tutoriales de la serie usan esta misma tarjeta (el display de este tutorial se reutiliza en el contador):

- [x] **Sumador de 2 bits** (tutorial 1) — [TikTok-Tang-Nano-Sumador2bits](https://github.com/ingiavanbeto/TikTok-Tang-Nano-Sumador2bits)
- [x] **Display de 7 segmentos** (tutorial 2, este repo)
- [ ] **Comparador de magnitud de 2 bits** (tutorial 3)
- [ ] **Contador de 0 a 9 con botón** (tutorial 4)
- [ ] **Semáforo con máquina de estados** (tutorial 5)
- [ ] **Registro de desplazamiento: luces que corren** (tutorial 6)

---

## 🎬 Video

- TikTok **[@profe.ivan.cruz](https://www.tiktok.com/@profe.ivan.cruz)** — video "De binario a 7 segmentos" (tutorial 2 de la serie Tang Nano 1K), donde se explica el problema, el código VHDL línea por línea, el archivo CST y el cableado con el diagrama de pines.

---

## 👤 Autor

**Ivan Cruz** — [@ingiavanbeto](https://github.com/ingiavanbeto)

Si te sirvió, dale ⭐ al repo y compártelo.

---

### 📄 Licencia

MIT — úsalo, modifícalo y compártelo libremente, solo conserva el crédito al autor.
