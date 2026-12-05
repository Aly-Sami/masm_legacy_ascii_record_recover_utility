# MASM-P06 Personal Study & Submission Guide

> **PERSONAL FILE — DO NOT INCLUDE IN YOUR SUBMISSION ZIP ARCHIVE.**

---

## 1. Visual Studio Setup (Before Running Tests)

1. Install **Irvine32** at `C:\Irvine` (must contain `Irvine32.inc`, `SmallWin.inc`, `VirtualKeys.inc`, `Macros.inc`, and `Irvine32.lib`).
   - If your Irvine32 folder is somewhere else, update **Project Properties → Microsoft Macro Assembler → General → Include Paths** and **Linker → General → Additional Library Directories** for both **Debug | Win32** and **Release | Win32**.
2. Copy the instructor-supplied **`COAOutput.inc`** into `msam/COAOutput.inc` (replacing the placeholder stub).
3. Open `msam.slnx` in Microsoft Visual Studio.
4. On the toolbar, confirm configuration = **Debug** and platform = **x86** (Win32). *(Do not build x64; Irvine32 is 32-bit x86 only.)*
5. Create an empty `Evidence/` folder in the repository root to store your 16 screenshots.

---

## 2. Running All 8 Public Test Cases & Capturing 16 Screenshots

### Quick Reference Table (Inputs, Expected Outputs & Checksum Hex)

> `asciiChecksum` is a 16-bit `WORD`. Because x86 is **little-endian**, the low byte appears first in the Memory window (e.g., `015Ch` appears as `5C 01`).

| Test | Exact `sourceRecord` Line in `msam/Main.asm` | Recovered Code | Formatted Record | Checksum (Dec) | Checksum (Hex) | Little-Endian Bytes |
| --- | --- | --- | --- | --- | --- | --- |
| T01 | `sourceRecord BYTE "321CBA",0` | `ABC123` | `ID: ABC123` | `348` | `015Ch` | `5C 01` |
| T02 | `sourceRecord BYTE "AAAAAA",0` | `AAAAAA` | `ID: AAAAAA` | `390` | `0186h` | `86 01` |
| T03 | `sourceRecord BYTE "000000",0` | `000000` | `ID: 000000` | `288` | `0120h` | `20 01` |
| T04 | `sourceRecord BYTE "aB3xY9",0` | `9Yx3Ba` | `ID: 9Yx3Ba` | `480` | `01E0h` | `E0 01` |
| T05 | `sourceRecord BYTE " A B C",0` | `C B A ` | `ID: C B A ` | `294` | `0126h` | `26 01` |
| T06 | `sourceRecord BYTE "      ",0` *(6 spaces)* | `      ` | `ID:       ` | `192` | `00C0h` | `C0 00` |
| T07 | `sourceRecord BYTE "123456",0` | `654321` | `ID: 654321` | `309` | `0135h` | `35 01` |
| T08 | `sourceRecord BYTE "Zz09 a",0` | `a 90zZ` | `ID: a 90zZ` | `446` | `01BEh` | `BE 01` |

### Repeat for Each Test `T01` through `T08`

1. **Edit only `sourceRecord`** in `msam/Main.asm` using the exact line from the table above. Leave every instruction in `.code` untouched.
2. **Rebuild:** press `Ctrl+Shift+B` (**Build → Build Solution**) and verify 0 errors.
3. **Console Screenshot:**
   - Press `Ctrl+F5` (**Start Without Debugging**).
   - Confirm the title `LEGACY ASCII RECORD RECOVERY UTILITY` and all four labelled lines (`Source record:`, `Recovered code:`, `Formatted record:`, `ASCII checksum:`) match the table.
   - Capture the console window and save it as `Evidence/Txx_ConsoleOutput.png`.
4. **Debugger Screenshot:**
   - Click on the `nop` line immediately under `resultsReady:` in `msam/Main.asm` and press `F9` to toggle a breakpoint.
   - Press `F5` (**Start Debugging**). Execution pauses on `nop` right after Stage 3 finishes and before Stage 4 runs.
   - Open **Debug → Windows → Registers** (shows `EAX` low 16 bits `AX` = checksum in hex, `ECX = 00000000`).
   - Open **Debug → Windows → Memory → Memory 1** and type `&recoveredCode` in the Address box. Because `recoveredCode` (7 bytes), `formattedRecord` (11 bytes), and `asciiChecksum` (2 bytes) are declared consecutively in `.data`, one Memory 1 view shows all three outputs together — including the terminating `00` bytes at `recoveredCode[6]` and `formattedRecord[10]` and the two little-endian bytes of `asciiChecksum`!
   - *(Tip: also enter `&sourceRecord` in Memory 2 or add `sourceRecord`, `recoveredCode`, `formattedRecord`, and `asciiChecksum` to the Watch window to show `sourceRecord` is unchanged.)*
   - Capture the Visual Studio debugger window (showing Registers + Memory/Watch + breakpoint at `resultsReady:`) and save it as `Evidence/Txx_DebuggerEvidence.png`.
   - Stop debugging (`Shift+F5`).
5. **Update `TestReport.md`:** change `Not run` to `Pass`, fill in the observed values, and confirm both screenshot filenames match.

---

## 3. Finalizing & Zipping for Submission

1. **Restore T01 default input** in `msam/Main.asm`:
   ```asm
   sourceRecord    BYTE "321CBA",0
   ```
   Rebuild (`Ctrl+Shift+B`) and run (`Ctrl+F5`) one final time to confirm T01 works cleanly.
2. **Complete documentation:**
   - In `README.md`: replace `NN` with your team number, fill in the Team Members table (names, IDs, contributions), set `Public tests passed: 8/8` and `Public tests failed: 0`, and adjust the AI Assistance Declaration if needed.
   - In `TestReport.md`: replace `NN` with your team number, verify all 8 rows have actual observed results and `Pass`, and update the footer to `Passed: 8 · Failed: 0 · Not run: 0`.
   - In `msam/Main.asm`: update `Team NN` in the header comment to your actual team number.
3. **Clean build/IDE caches** before zipping: delete `.vs/`, `msam/Debug/`, `Debug/`, `Release/`, `x64/`, and `msam/msam.vcxproj.user` (any `*.user` files).
4. **Verify your ZIP structure** (`MASM-P06_TeamNN.zip`, replacing `NN` with your team number):
   ```text
   MASM-P06_TeamNN/
     msam.slnx
     README.md
     TestReport.md
     msam/
       Main.asm
       COAOutput.inc
       msam.vcxproj
       msam.vcxproj.filters
     Evidence/
       T01_ConsoleOutput.png
       T01_DebuggerEvidence.png
       ...
       T08_ConsoleOutput.png
       T08_DebuggerEvidence.png
   ```
   - **Do NOT include:** `STUDY_AND_SUBMISSION_GUIDE.md`, `co_fall2026_final_project-06.pdf`, `.git/`, `.gitignore`, `LICENSE`, `.vs/`, `Debug/`, `Release/`, `x64/`, or `*.user`.

### PowerShell Packaging Script (Run from Repository Root)

```powershell
$Team = "12"  # <-- replace with your 2-digit team number
$Pkg  = "MASM-P06_Team$Team"

Remove-Item -Recurse -Force $Pkg, "$Pkg.zip" -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Path "$Pkg\msam", "$Pkg\Evidence" | Out-Null

Copy-Item "msam.slnx", "README.md", "TestReport.md" -Destination $Pkg
Copy-Item "msam\Main.asm", "msam\COAOutput.inc", "msam\msam.vcxproj", "msam\msam.vcxproj.filters" -Destination "$Pkg\msam"
Copy-Item "Evidence\T0[1-8]_*.png" -Destination "$Pkg\Evidence"

# Quick sanity check: should list exactly 16 PNGs
(Get-ChildItem "$Pkg\Evidence\*.png").Count

Compress-Archive -Path $Pkg -DestinationPath "$Pkg.zip" -Force
Remove-Item -Recurse -Force $Pkg
```

---

## 4. Individual Defense Prep — Section 6.10 Questions (20 Marks)

### Q1. How are ASCII strings stored in memory?
Each character is stored as a single 8-bit unsigned byte containing its 7-bit ASCII code (`00h`–`7Fh`) at consecutive ascending memory addresses, followed by a terminating `00h` (NUL) byte. For example, `sourceRecord BYTE "321CBA",0` occupies 7 contiguous bytes:

| Index | `0` | `1` | `2` | `3` | `4` | `5` | `6` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Character | `'3'` | `'2'` | `'1'` | `'C'` | `'B'` | `'A'` | `NUL` |
| Decimal | `51` | `50` | `49` | `67` | `66` | `65` | `0` |
| Hex | `33h` | `32h` | `31h` | `43h` | `42h` | `41h` | `00h` |

### Q2. Why is the destination buffer larger than the number of visible characters?
Null-terminated (C-style) strings require **one extra byte** at the end to store the `00h` NUL terminator. Library routines like Irvine32's `WriteString` read characters one by one until they encounter `00h`.
- `recoveredCode` holds 6 visible characters + 1 NUL byte = **7 bytes** (`recoveredCode[0..5]` for chars, `recoveredCode[6] = 0`).
- `formattedRecord` holds 4 prefix characters (`"ID: "`) + 6 visible characters + 1 NUL byte = **11 bytes** (`formattedRecord[0..9]` for chars, `formattedRecord[10] = 0`).

### Q3. How does the program traverse the source string backward?
In Stage 1, `ESI` is initialized to `OFFSET sourceRecord + RECORD_LEN - 1` (i.e., `&sourceRecord[5]`, the last visible character before the NUL), while `EDI` points to `recoveredCode[0]` and `EBX` points to `formattedRecord[4]`. `ECX` is set to `RECORD_LEN` (`6`).
On each iteration of `ReverseLoop`:
- `movzx dx, BYTE PTR [esi]` reads the current source character via indirect addressing.
- `dec esi` moves the source pointer backward by 1 byte (`5 → 4 → 3 → 2 → 1 → 0`).
- `inc edi` and `inc ebx` move both destination pointers forward by 1 byte.
- `loop ReverseLoop` decrements `ECX` and jumps back while `ECX != 0`, executing exactly 6 times without modifying `sourceRecord`.

*(Alternative approach to mention if asked: indexed addressing with `sourceRecord[ecx - 1]`, which naturally counts down from index 5 to 0 as `ECX` runs from 6 down to 1.)*

### Q4. How is the formatted record constructed?
`formattedRecord` is declared as `BYTE "ID: ", RECORD_LEN+1 DUP(0)` (11 bytes total), which places the fixed 4-byte prefix `"ID: "` at indices `0..3` at assembly time. At runtime:
1. Stage 1 points `EBX` to `OFFSET formattedRecord + PREFIX_LEN` (index `4`, right after `"ID: "`).
2. Stage 2 copies each reversed byte (`DL`) into `[EBX]` and runs `inc ebx` across indices `4..9`.
3. Stage 3 explicitly writes `0` to `formattedRecord[PREFIX_LEN + RECORD_LEN]` (index `10`) using direct-offset addressing to guarantee null termination.

### Q5. Why does reversing a string not change its additive ASCII checksum?
Integer addition is **commutative** ($a + b = b + a$) and **associative** ($(a + b) + c = a + (b + c)$). Summing the exact same six character codes backward (`5 → 0`) or forward (`0 → 5`) produces the identical sum. Because order does not affect an additive sum, this simple checksum is useful for basic diagnostics (catching a changed character), but cannot detect swapped or reordered characters.

### Q6. What might happen if the terminating zero byte were missing?
`WriteString` has no length parameter — it keeps printing consecutive bytes in memory until it accidentally hits a `00h` byte. That causes **buffer over-read / corrupted output** (printing adjacent variables or garbage) and, if no `00h` exists before an unmapped memory page, an access violation crash.
- **Concrete example in our program:** In `.data`, `formattedRecord` is declared immediately after `recoveredCode`. If `recoveredCode[6]` were non-zero (missing NUL), calling `WriteString` on `recoveredCode` would keep printing straight into `formattedRecord`, displaying `ABC123ID: ABC123` instead of `ABC123`!

---

## 5. Live-Modification Exercise Prep

### Quick ASCII Reference (Memorize These Anchors)
| Character(s) | Decimal | Hex |
| --- | --- | --- |
| Space (`' '`) | `32` | `20h` |
| `'0'` – `'9'` | `48` – `57` | `30h` – `39h` |
| `'A'` – `'Z'` | `65` – `90` | `41h` – `5Ah` |
| `'a'` – `'z'` | `97` – `122` | `61h` – `7Ah` |

### Worked Example: Predicting a 1-Character Change
Suppose the instructor takes T01 (`"321CBA"`, recovered `"ABC123"`, checksum `348`) and changes the last character `'A'` (`65`) to `'B'` (`66`), giving `"321CBB"`:
- **New recovered code:** reverse `"321CBB"` → `"BBC123"`
- **New formatted record:** `"ID: BBC123"`
- **New checksum:** don't re-add all 6 characters from scratch — just apply the delta: `348 + (66 - 65) = 349` (`015Dh`).

### Likely Instructor Follow-Up Questions & Modifications
1. **Change the prefix** (e.g., `"REC: "` instead of `"ID: "`):
   - Update `PREFIX_LEN = 5` and `formattedRecord BYTE "REC: ", RECORD_LEN+1 DUP(0)`. Because Stage 1 uses `OFFSET formattedRecord + PREFIX_LEN` and Stage 3 uses `formattedRecord[PREFIX_LEN + RECORD_LEN]`, all offset math updates automatically!
2. **Change `asciiChecksum` from `WORD` to `DWORD`:**
   - Change `asciiChecksum DWORD 0`, initialize `mov eax, 0`, zero-extend with `movzx edx, BYTE PTR [esi]`, accumulate with `add eax, edx`, store with `mov asciiChecksum, eax`, and print with `mov eax, asciiChecksum` + `call WriteDec`.
3. **Why use `movzx dx, BYTE PTR [esi]` instead of `mov dx, [esi]`?**
   - `mov dx, [esi]` reads **2 bytes** (a 16-bit word, pulling in two neighboring characters at once), which corrupts the checksum. `movzx dx, BYTE PTR [esi]` reads **exactly 1 byte** into `DL` and sets the upper byte `DH = 0` so unsigned addition into `AX` is exact.
4. **Why doesn't the loop need `CMP` or a conditional jump?**
   - Because the record length is fixed (`6`). The x86 `LOOP` instruction automatically decrements `ECX` and jumps to the target label as long as `ECX != 0`, staying strictly within the Chapters 1–4 permitted instruction set.
5. **Can `asciiChecksum` overflow a `WORD` (16-bit unsigned)?**
   - No. Even six maximum standard ASCII characters (`127 × 6 = 762`) or six max unsigned bytes (`255 × 6 = 1530`) fit easily inside a 16-bit unsigned `WORD` (max `65,535`). However, it **would** overflow an 8-bit `BYTE` (max `255`), which is why `WORD` (and `MOVZX`) is required.
