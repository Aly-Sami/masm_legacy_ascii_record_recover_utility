# Project Test Report

- **Project ID:** MASM-P06
- **Project Title:** Legacy ASCII Record Recovery Utility
- **Team Number:** 17

| Test | Result | Observed results / notes |
| --- | --- | --- |
| T01 | Pass | Source: `"321CBA"` (unchanged); Recovered: `"ABC123"`; Formatted: `"ID: ABC123"`; Checksum: `348` (`015Ch`, `5C 01`). NUL terminators verified at `recoveredCode[6]` and `formattedRecord[10]`. Evidence: `evidences/T01/E3_ConsoleOutput.png`, `evidences/T01/E1_DebuggerEvidence.png`, `evidences/T01/E2_DebuggerEvidence.png`. |
| T02 | Pass | Source: `"AAAAAA"` (unchanged); Recovered: `"AAAAAA"`; Formatted: `"ID: AAAAAA"`; Checksum: `390` (`0186h`, `86 01`). NUL terminators verified in Memory window. Evidence: `evidences/T02/E3_ConsoleOutput.png`, `evidences/T02/E1_DebuggerEvidence.png`, `evidences/T02/E2_DebuggerEvidence.png`. |
| T03 | Pass | Source: `"000000"` (unchanged); Recovered: `"000000"`; Formatted: `"ID: 000000"`; Checksum: `288` (`0120h`, `20 01`). NUL terminators verified in Memory window. Evidence: `evidences/T03/E3_ConsoleOutput.png`, `evidences/T03/E1_DebuggerEvidence.png`, `evidences/T03/E2_DebuggerEvidence.png`. |
| T04 | Pass | Source: `"aB3xY9"` (unchanged); Recovered: `"9Yx3Ba"`; Formatted: `"ID: 9Yx3Ba"`; Checksum: `480` (`01E0h`, `E0 01`). Exact uppercase/lowercase preserved; NUL terminators verified. Evidence: `evidences/T04/E3_ConsoleOutput.png`, `evidences/T04/E1_DebuggerEvidence.png`, `evidences/T04/E2_DebuggerEvidence.png`. |
| T05 | Pass | Source: `" A B C"` (unchanged); Recovered: `"C B A "`; Formatted: `"ID: C B A "`; Checksum: `294` (`0126h`, `26 01`). Leading/embedded/trailing spaces (`20h`) and NUL bytes (`00h`) verified in Memory window. Evidence: `evidences/T05/E3_ConsoleOutput.png`, `evidences/T05/E1_DebuggerEvidence.png`, `evidences/T05/E2_DebuggerEvidence.png`. |
| T06 | Pass | Source: `"      "` (6 spaces, unchanged); Recovered: `"      "`; Formatted: `"ID:       "`; Checksum: `192` (`00C0h`, `C0 00`). Six `20h` space bytes and NUL terminators (`00h`) verified in Memory window. Evidence: `evidences/T06/E3_ConsoleOutput.png`, `evidences/T06/E1_DebuggerEvidence.png`, `evidences/T06/E2_DebuggerEvidence.png`. |
| T07 | Pass | Source: `"123456"` (unchanged); Recovered: `"654321"`; Formatted: `"ID: 654321"`; Checksum: `309` (`0135h`, `35 01`). NUL terminators verified in Memory window. Evidence: `evidences/T07/E3_ConsoleOutput.png`, `evidences/T07/E1_DebuggerEvidence.png`, `evidences/T07/E2_DebuggerEvidence.png`. |
| T08 | Pass | Source: `"Zz09 a"` (unchanged); Recovered: `"a 90zZ"`; Formatted: `"ID: a 90zZ"`; Checksum: `446` (`01BEh`, `BE 01`). Mixed case, digits, embedded space (`20h`), and NUL terminators verified. Evidence: `evidences/T08/E3_ConsoleOutput.png`, `evidences/T08/E1_DebuggerEvidence.png`, `evidences/T08/E2_DebuggerEvidence.png`. |

**Passed:** 8 | **Failed:** 0 | **Not run:** 0

## Notes
- All 8 public test cases (`T01`–`T08`) were executed independently via clean **Rebuild Solution** (`Debug / x86`) in Visual Studio.
- Each test verified both console output and memory/register state at the `resultsReady` and `evidenceReady` breakpoints.
- Default `T01` input (`"321CBA"`) has been restored in `Main.asm` for final submission.