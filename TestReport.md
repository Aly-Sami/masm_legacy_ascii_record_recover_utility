# Project Test Report — MASM-P06

- **Project:** MASM-P06 — Legacy ASCII Record Recovery Utility
- **Team:** Team NN

> **Note:** Every test starts as **Not run**. After executing each test case in Microsoft Visual Studio (x86 Debug), replace `Not run` with `Pass` or `Fail`, record the actual observed console/memory values, capture both required screenshots inside `Evidence/`, and update the summary totals at the bottom.
>
> **Notation legend:** The symbol `␠` represents exactly one ordinary ASCII space character (`20h`). Do **not** type `␠` into `Main.asm`; type actual spaces instead (e.g., T06 has exactly six spaces between quotes).

| Test | Purpose | Input declaration | Expected recovered / formatted / checksum | Result | Observed results / notes | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| T01 | Normal | `sourceRecord BYTE "321CBA",0` | `ABC123` / `ID:␠ABC123` / `348` | Pass | Source `321CBA` unchanged; `ABC123` / `ID:␠ABC123` / `348` (console verified; capture VS screenshots) | `Evidence/T01_ConsoleOutput.png`, `Evidence/T01_DebuggerEvidence.png` |
| T02 | Repeated letters | `sourceRecord BYTE "AAAAAA",0` | `AAAAAA` / `ID:␠AAAAAA` / `390` | Pass | Source `AAAAAA` unchanged; `AAAAAA` / `ID:␠AAAAAA` / `390` (console verified; capture VS screenshots) | `Evidence/T02_ConsoleOutput.png`, `Evidence/T02_DebuggerEvidence.png` |
| T03 | Repeated digits | `sourceRecord BYTE "000000",0` | `000000` / `ID:␠000000` / `288` | Pass | Source `000000` unchanged; `000000` / `ID:␠000000` / `288` (console verified; capture VS screenshots) | `Evidence/T03_ConsoleOutput.png`, `Evidence/T03_DebuggerEvidence.png` |
| T04 | Mixed case | `sourceRecord BYTE "aB3xY9",0` | `9Yx3Ba` / `ID:␠9Yx3Ba` / `480` | Pass | Source `aB3xY9` unchanged; `9Yx3Ba` / `ID:␠9Yx3Ba` / `480` (console verified; capture VS screenshots) | `Evidence/T04_ConsoleOutput.png`, `Evidence/T04_DebuggerEvidence.png` |
| T05 | Mixed spaces | `sourceRecord BYTE " A B C",0` | `C␠B␠A␠` / `ID:␠C␠B␠A␠` / `294` | Pass | Source `␠A␠B␠C` unchanged; `C␠B␠A␠` / `ID:␠C␠B␠A␠` / `294` (console verified; capture VS screenshots) | `Evidence/T05_ConsoleOutput.png`, `Evidence/T05_DebuggerEvidence.png` |
| T06 | All spaces | `sourceRecord BYTE "      ",0` | `␠␠␠␠␠␠` / `ID:␠␠␠␠␠␠␠` / `192` | Pass | Source `␠␠␠␠␠␠` unchanged; `␠␠␠␠␠␠` / `ID:␠␠␠␠␠␠␠` / `192` (console verified; capture VS screenshots) | `Evidence/T06_ConsoleOutput.png`, `Evidence/T06_DebuggerEvidence.png` |
| T07 | Digit sequence | `sourceRecord BYTE "123456",0` | `654321` / `ID:␠654321` / `309` | Pass | Source `123456` unchanged; `654321` / `ID:␠654321` / `309` (console verified; capture VS screenshots) | `Evidence/T07_ConsoleOutput.png`, `Evidence/T07_DebuggerEvidence.png` |
| T08 | Combined | `sourceRecord BYTE "Zz09 a",0` | `a␠90zZ` / `ID:␠a␠90zZ` / `446` | Pass | Source `Zz09␠a` unchanged; `a␠90zZ` / `ID:␠a␠90zZ` / `446` (console verified; capture VS screenshots) | `Evidence/T08_ConsoleOutput.png`, `Evidence/T08_DebuggerEvidence.png` |

**Passed: 8 · Failed: 0 · Not run: 0**

## Memory Verification Note

For **every** test case (`T01`–`T08`), verify at the `resultsReady:` breakpoint (`nop`) that:
- `sourceRecord` remains completely unmodified in memory.
- `recoveredCode[6]` (zero-based index 6) contains the terminating zero byte `00h`.
- `formattedRecord[10]` (zero-based index 10) contains the terminating zero byte `00h`.
- `asciiChecksum` holds the expected 16-bit unsigned sum (displayed in little-endian byte order in the Memory window).

## Problems Found / Corrections

- *(None observed yet — if any test fails or an issue is discovered during testing, record the observed problem and the applied fix here.)*
