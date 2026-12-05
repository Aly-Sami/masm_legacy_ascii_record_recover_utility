# MASM Mini-Project Submission

## Project Information

- **Project ID:** MASM-P06
- **Project title:** Legacy ASCII Record Recovery Utility
- **Team number:** NN

## Team Members

| Student name | Student ID | Main contribution |
| --- | --- | --- |
| [Name] | [ID] | [Contribution] |
| [Name] | [ID] | [Contribution] |
| [Name] | [ID] | [Contribution] |
| [Name] | [ID] | [Contribution] |

## Application Overview

This 32-bit x86 MASM console application recovers six-character identification records stored in reverse ASCII order by a simulated legacy device. Without modifying the original input string in memory, the utility reverses the six characters at runtime, constructs a null-terminated formatted identification string prefixed with `"ID: "`, computes a 16-bit additive ASCII checksum over only the six visible characters, and prints a labelled report to the console.

## Implementation Summary

The application follows the four-stage MASM structure using only Chapters 1–4 instructions. In `.data`, `sourceRecord` (7-byte `BYTE` array) stores the unmodified input, `recoveredCode` reserves 7 bytes (`6 + NUL`), `formattedRecord` reserves 11 bytes (`"ID: "` plus `6 + NUL`), and `asciiChecksum` stores the 16-bit `WORD` sum.

In Stage 1, `OFFSET`-plus-constant expressions initialize `ESI` to `sourceRecord + 5`, `EDI` to `recoveredCode`, and `EBX` to `formattedRecord + 4`, while `ECX` holds the fixed count `6` and `AX` is cleared to `0`. In Stage 2, a fixed-count `LOOP` reads bytes backward from `[ESI]` via indirect addressing with `MOVZX` into `DX` to zero-extend each ASCII byte before accumulating into `AX`. Simultaneously, `DL` is written forward to `[EDI]` and `[EBX]`, with `DEC ESI`, `INC EDI`, and `INC EBX` advancing pointers in opposite directions while leaving `sourceRecord` untouched. In Stage 3, `AX` is saved to `asciiChecksum`, and direct-offset addressing writes terminating zero bytes to `recoveredCode[6]` and `formattedRecord[10]`, followed by `resultsReady: nop`. Stage 4 prints all labelled results via Irvine32 (`WriteString`, `WriteDec`, `Crlf`).

## Build and Execution Instructions

1. Ensure the **Irvine32** library is installed at `C:\Irvine` (containing `Irvine32.inc`, `SmallWin.inc`, `VirtualKeys.inc`, `Macros.inc`, and `Irvine32.lib`). If Irvine32 is in a different directory, update **Project Properties → Microsoft Macro Assembler → General → Include Paths** and **Linker → General → Additional Library Directories**.
2. Replace the placeholder `msam/COAOutput.inc` with the instructor-supplied `COAOutput.inc`.
3. Open `msam.slnx` in Microsoft Visual Studio (with the *Desktop development with C++* workload installed).
4. Set the solution configuration to **Debug** and the solution platform to **x86** (Win32).
5. Build the solution via **Build → Build Solution** (`Ctrl+Shift+B`).
6. Run the console application without debugging via **Debug → Start Without Debugging** (`Ctrl+F5`) to view the complete console report.
7. For debugger verification, place a breakpoint (`F9`) on the `nop` instruction immediately after the `resultsReady:` label in `msam/Main.asm`, then press `F5` (**Start Debugging**) and inspect the **Registers** and **Memory** windows.

## Testing Summary

- **Public tests passed:** __/8 (fill in after running)
- **Public tests failed:** __
- **Known limitations:** Input length is fixed at exactly six visible ASCII characters by design; no invalid-input detection or error recovery is performed per specification; building requires Irvine32 at `C:\Irvine` (or updated project paths) and the instructor-supplied `COAOutput.inc`.

## AI Assistance Declaration

An AI coding assistant (Antigravity) was used to help draft the MASM implementation, inline comments, project configuration, and documentation templates. All team members reviewed, tested, and verified the code and can explain and modify every instruction during the project discussion. `[Edit this statement as needed to reflect actual team usage.]`

## Team Declaration

All team members confirm that they have reviewed the submitted implementation, understand its computational logic, and can explain and modify it during the project discussion.
