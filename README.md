# 8085 Test Program

This repository contains a small collection of Intel 8085 assembly study programs and instruction notes. They cover 8-bit arithmetic, array operations, block memory transfers, and basic subroutine, stack, and interrupt logic.

## Contents

- `ADD TWO NUMBERS TO APPROACHES.asm` - Compares two ways to add 8-bit numbers with carry (a 22-byte version using direct addressing with `LDA` and `STA`, and a 17-byte version using the `HL` register pair with `LXI H` and `MOV M`). It also includes forward block transfer, inverted block transfer, and two block-exchange routines.
- `Add series of numbers.asm` - Holds several short snippets: summing a 10-byte series (`2000H` to `2009H`) with carry tracking, two drafts for finding the maximum value in an array (including `CMP M`), counting even and odd bytes with `RRC`, a short note on sign detection using `RLC`, and counting set bits in a byte stored at `2000H`.
- `Reconstruction of sampled.asm` - Contains notes on 8085 branch instructions (`CALL`, `RET`, `CZ`, `CNZ`, `RZ`, `RNZ`), stack pointer behavior for `PUSH` and `POP`, and software restart interrupts (`RST 0` to `RST 5`).

## What the Routines Cover

- 8-bit addition with carry:
  1. Approach 1 (22 bytes) loads operands from `2000H` and `2001H` using `LDA`, keeps the carry in register `C`, and stores the sum at `2002H` and carry at `2003H`.
  2. Approach 2 (17 bytes) walks through memory with the `HL` pointer (`LXI H, 2000H` and `INX H`), which trims the size and keeps the routine easier to reuse.
- Block operations between `2000H` and `3000H` (10 bytes): sequential copy using `BC` and `DE`, reverse-order copy starting at `3009H`, and in-place block exchange over 10 iterations.
- Array and bit routines: 10-byte series sum (`A` holds the sum, `B` holds the carry, stored right after the block), even/odd tally using `RRC`, and an 8-iteration set-bit count stored at `2001H`.

## How to Run

These files act as multi-snippet study notebooks rather than standalone programs that assemble directly.

1. Open an 8085 simulator such as GNUSim8085, Sim8085, or 8085 Simulator IDE.
2. Copy the single routine you want to test out of the file.
3. Load input bytes into memory starting at `2000H` (and `3000H` for the block-exchange snippets).
4. Adjust any informal syntax before assembling.

## Notes

- A few snippets still use rough notebook syntax, such as `//` or `%` instead of `;` for comments, `:` on comment lines, repeated `back:` labels, `lda a,2000h` instead of `lda 2000h`, and missing `skip:` labels.
- Despite its filename, `Reconstruction of sampled.asm` contains 8085 branch, stack, and interrupt notes rather than signal sampling code.
- The `// Find max min` section in `Add series of numbers.asm` is only a placeholder comment right now.
