# Vala portable setup for Windows x64

[Download Vala-Windows-x64.zip](https://github.com/jjmars23/bh/releases/download/vala-portable-1/Vala-Windows-x64.zip)

If Windows cannot find the path, save [Repair-Vala.cmd](https://github.com/jjmars23/bh/releases/download/vala-portable-1/Repair-Vala.cmd) beside the original downloaded ZIP and run it while online. It checks the archive, extracts a new copy under LocalAppData and runs setup and the UCI tests. On success the engine folder opens. Choose Vala.exe in Arena.

For manual setup, extract the complete ZIP to a writable folder and run **Setup-and-test.cmd** while online. After PASS, install **Vala.exe** in Arena 3.5.1 as a UCI engine. No admin privileges required. Select the release asset above, not GitHub's automatically generated source archive.

The default is aggressive with a fixed 20-second budget. For timed games set **TimeMs = 0**. First setup retrieves Vala, Maia-3 weights and local runtime components separately. Review README.txt in the package for requirements and terms.

Independent packaging of [Vala by Avo-k](https://github.com/Avo-k/vala). Tested on Linux and under Wine. [Windows Server 2022 verification](https://github.com/jjmars23/bh/actions/runs/50200276488) passed with the repair script, Maia and five legal moves. Arena itself remains untested.

SHA-256 of the 136,190,610-byte ZIP

`950c1b1f431c426c97eaaf340d5a05eb90d1a00f7a0dec1c937c709fb2410677`
