# MASM Legacy ASCII Record Recover Utility

## Project Information

- **Project ID:** MASM-P06
- **Project title:** Legacy ASCII Record Recovery Utility
- **Team number:** 17

## Team Members

| Student name | Student ID | Main contribution |
| --- | --- | --- |
| Abdelhalim Yasser Abdelhalim | 212400555 | Core x86 MASM implementation, memory layout design, and code review |
| Ali Samy Abdo | 212401808 | Core MASM logic refinement, Visual Studio debugging setup, and T01–T08 evidence capture |
| Nour ELdeen Shaban | 212400844 | Test case verification (T01–T08) and checksum/ASCII validation |
| Yousef Mohamed Abdelsatar | 212401898 | Debugger register and memory inspection analysis |
| Bola Hany Adly | 212400225 | Build configuration (`Debug / x86`), Irvine32 integration, and testing |
| Yousef Hany Ibrahim | 212401419 | Documentation (`README.md`, `TestReport.md`) and final submission packaging |

---

## Application Overview

**Legacy ASCII Record Recovery Utility (MASM-P06)** is a 32-bit x86 (IA-32) Assembly console application built with Microsoft MASM and Irvine32. It recovers fixed-length 6-character legacy ASCII records stored in reverse order without modifying the original input.

For a null-terminated 6-character `sourceRecord`, the application:
1. Reverses the 6 characters into `recoveredCode`, preserving exact capitalization and whitespace (leading, trailing, and embedded spaces).
2. Builds `formattedRecord` by prepending the 4-byte `"ID: "` prefix to the recovered characters.
3. Computes the 16-bit unsigned `asciiChecksum` as the sum of the ASCII values of the 6 characters (excluding the prefix and NUL terminator).
4. Prints the source record, recovered code, formatted record, and decimal checksum to the console.

---

## Implementation Summary

The program defines a contiguous `.data` segment containing `sourceRecord` (7 bytes), `recoveredCode` (7 bytes), `formattedRecord` (11 bytes, initialized with `"ID: "`), and `asciiChecksum` (16-bit `WORD`), along with symbolic constants `RECORD_LEN = 6` and `PREFIX_LEN = 4`.

In `.code`, `ESI` is initialized to the last character of `sourceRecord` (`OFFSET sourceRecord + RECORD_LEN - 1`), `EDI` to `OFFSET recoveredCode`, `EBX` to `OFFSET formattedRecord + PREFIX_LEN`, `ECX` to `RECORD_LEN`, and `AX` to `0`. A single fixed-count `LOOP` (`ReverseLoop`) traverses `sourceRecord` backward while advancing `EDI` and `EBX` forward. Each iteration zero-extends the current byte (`movzx dx, BYTE PTR [esi]`), writes `DL` to `[EDI]` and `[EBX]`, and accumulates `DX` into `AX`. After the loop, `AX` is stored in `asciiChecksum` and explicit NUL terminators (`00h`) are written to `recoveredCode[6]` and `formattedRecord[10]`. Two `NOP` checkpoints (`resultsReady` and `evidenceReady`) support debugger verification before and after console output. All core logic strictly uses Chapters 1–4 instructions.

---

## Build and Execution Instructions

1. Open `msam.slnx` in Microsoft Visual Studio.
2. Set the solution configuration to **Debug** and the platform to **x86** (Win32).
3. After updating `sourceRecord` in `msam/Main.asm`, save all files (`Ctrl + Shift + S`) and run **Build → Rebuild Solution** (`Ctrl + Alt + F7`).
4. **Normal Execution:** Press `Ctrl + F5` (Start Without Debugging) to run and view the console output.
5. **Debugger Verification:**
   - Place breakpoints (`F9`) on `resultsReady: nop` and `evidenceReady: nop` in `msam/Main.asm`.
   - Press `F5` (Start Debugging) and inspect **Watch 1**, **Memory 1** (`&sourceRecord` in 1-byte Hex + ANSI), and **Registers**.
   - Continue (`F5`) through the second checkpoint until normal termination.

---

## Testing Summary

- **Public tests passed:** 8 / 8 (`T01`–`T08`)
- **Public tests failed:** 0
- **Known limitations:** Assumes a valid fixed-length 6-character null-terminated ASCII input (`RECORD_LEN = 6`) per specification; leading, trailing, and whitespace-only outputs (`T05`, `T06`) are verified via the Visual Studio Memory window; the simple additive ASCII checksum cannot detect character transposition.

---

## AI Assistance Declaration

Google Gemini and AI QA auditing were used strictly for documentation structuring, Visual Studio debugging setup guidance, and pre-submission verification. All MASM x86 assembly implementation, test executions (`T01`–`T08`), and console/debugger screenshot captures were completed and verified locally by the team.

---

## Team Declaration

All members of **Team 17** confirm that we have reviewed the submitted implementation, understand its computational logic, register usage, and memory layout, and can explain and modify the code during the project discussion.

---

## Evidence Requirements (T01–T08)

Evidence for all 8 public test cases is organized under `evidences/T01/` through `evidences/T08/`. Each test folder contains two Visual Studio debugger captures (`E1_DebuggerEvidence.png`, `E2_DebuggerEvidence.png`) and the console output capture (`E3_ConsoleOutput.png`):

| Test ID | Console Output | Debugger Output |
| --- | --- | --- |
| `T01` | [E3_ConsoleOutput.png](evidences/T01/E3_ConsoleOutput.png) | [E1_DebuggerEvidence.png](evidences/T01/E1_DebuggerEvidence.png) / [E2_DebuggerEvidence.png](evidences/T01/E2_DebuggerEvidence.png) |
| `T02` | [E3_ConsoleOutput.png](evidences/T02/E3_ConsoleOutput.png) | [E1_DebuggerEvidence.png](evidences/T02/E1_DebuggerEvidence.png) / [E2_DebuggerEvidence.png](evidences/T02/E2_DebuggerEvidence.png) |
| `T03` | [E3_ConsoleOutput.png](evidences/T03/E3_ConsoleOutput.png) | [E1_DebuggerEvidence.png](evidences/T03/E1_DebuggerEvidence.png) / [E2_DebuggerEvidence.png](evidences/T03/E2_DebuggerEvidence.png) |
| `T04` | [E3_ConsoleOutput.png](evidences/T04/E3_ConsoleOutput.png) | [E1_DebuggerEvidence.png](evidences/T04/E1_DebuggerEvidence.png) / [E2_DebuggerEvidence.png](evidences/T04/E2_DebuggerEvidence.png) |
| `T05` | [E3_ConsoleOutput.png](evidences/T05/E3_ConsoleOutput.png) | [E1_DebuggerEvidence.png](evidences/T05/E1_DebuggerEvidence.png) / [E2_DebuggerEvidence.png](evidences/T05/E2_DebuggerEvidence.png) |
| `T06` | [E3_ConsoleOutput.png](evidences/T06/E3_ConsoleOutput.png) | [E1_DebuggerEvidence.png](evidences/T06/E1_DebuggerEvidence.png) / [E2_DebuggerEvidence.png](evidences/T06/E2_DebuggerEvidence.png) |
| `T07` | [E3_ConsoleOutput.png](evidences/T07/E3_ConsoleOutput.png) | [E1_DebuggerEvidence.png](evidences/T07/E1_DebuggerEvidence.png) / [E2_DebuggerEvidence.png](evidences/T07/E2_DebuggerEvidence.png) |
| `T08` | [E3_ConsoleOutput.png](evidences/T08/E3_ConsoleOutput.png) | [E1_DebuggerEvidence.png](evidences/T08/E1_DebuggerEvidence.png) / [E2_DebuggerEvidence.png](evidences/T08/E2_DebuggerEvidence.png) |

---

## Video Demonstration

A walkthrough video demonstrating the build, execution, and Visual Studio debugger verification of **MASM-P06** is stored in the `evidences/` folder:

- [MASM-P06_Team17.mp4](evidences/MASM-P06_Team17.mp4)
