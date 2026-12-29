# 8085 Test Program

A collection of **Intel 8085 microprocessor assembly** study programs and instruction-set notes covering 8-bit arithmetic, array processing, block memory transfers, and subroutine/stack branch logic.

---

## Repository Contents

| File | Description |
| :--- | :--- |
| `ADD TWO NUMBERS TO APPROACHES.asm` | Two approaches to 8-bit addition with carry (22-byte direct-addressing version using `LDA`/`STA` vs. 17-byte `HL` register-pair version using `LXI H`/`MOV M`), plus forward block transfer, inverted block transfer, and two block-exchange routines. |
| `Add series of numbers.asm` | Multi-snippet collection covering summing a 10-byte series (`2000H`–`2009H`) with carry tracking, finding the maximum value in an array (two drafts, including `CMP M`), counting even vs. odd bytes via `RRC`, a note on sign detection via `RLC`, and counting set bits (`1`s) in a byte at `2000H`. |
| `Reconstruction of sampled.asm` | Reference notes on 8085 branch logic (`CALL`, `RET`, conditional `CZ`/`CNZ`/`RZ`/`RNZ`), stack pointer behavior for `PUSH`/`POP`, and software restart interrupts (`RST 0`–`RST 5`). |
| `New Dgaocument.asm` | Empty placeholder file (0 bytes). |

---

## Program Highlights

### 8-bit Addition with Carry
- **Approach 1 (22 bytes):** Loads operands from `2000H` and `2001H` with `LDA`, tracks carry in register `C`, and writes sum to `2002H` and carry to `2003H`.
- **Approach 2 (17 bytes):** Uses the `HL` pointer (`LXI H, 2000H`) and `INX H` to reduce program size and make the routine reusable.

### Block Operations (`2000H` ↔ `3000H`, 10 bytes)
- **Block Transfer:** Copies 10 bytes sequentially from `2000H` to `3000H` using `BC` and `DE` register pairs.
- **Inverted Block Transfer:** Copies 10 bytes from `2000H` in reverse order starting at `3009H`.
- **Block Exchange:** Swaps contents between `2000H` and `3000H` across 10 iterations.

### Array & Bit Manipulation
- **Series Sum:** Accumulates 10 bytes starting at `2000H` (`A` = sum, `B` = carry) and stores the 16-bit result immediately after the block.
- **Even / Odd Count:** Rotates each byte right through carry (`RRC`) and tallies odd (`B`) and even (`D`) counts.
- **Set-Bit Count (Hamming Weight):** Loops 8 times over the byte at `2000H` using `RRC`, storing the count of `1` bits at `2001H`.

---

## How to Run

These files are **multi-snippet reference notebooks** rather than standalone single-program `.asm` builds. To execute any individual routine:

1. Open an Intel 8085 simulator (such as **GNUSim8085**, **Sim8085**, or **8085 Simulator IDE**).
2. Copy the single routine you want to test (each file contains multiple snippets separated by comments).
3. Populate input bytes in memory starting at `2000H` (and `3000H` for block exchanges).
4. Adjust minor syntax conventions for your assembler before assembling.

> **Notes:**
> - Several snippets contain study-draft syntax quirks (e.g., `//` or `%` comments instead of `;`, `:` used instead of `;` on a few comment lines, duplicate `back:` labels, `lda a,2000h` instead of `lda 2000h`, and missing `skip:` labels). Clean up the target snippet before assembling.
> - In `Reconstruction of sampled.asm`, the contents cover 8085 branch/stack/interrupt notes rather than signal sampling reconstruction.
> - The `// Find max min` section in `Add series of numbers.asm` is a stub comment awaiting implementation.
