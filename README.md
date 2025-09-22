# TI-MSP430-VScode-template-workspace
Provides a starting point to write and debug C and assembly programs for the MSP430 MCU in Microsoft VSCode. Tested with the msp430g2553 MCU on the TI Launchpad kit MSP-EXP430G2ET using Fedora linux 42. This project can debug and single step assembly only and C programs.  


# Installation
- Install MSP430-gcc-opensource from TI's website https://www.ti.com/tool/MSP430-GCC-OPENSOURCE. (The gcc included in my distro's repo was broken).
- Install mspdebug from your distro or Daniel Beer's git https://github.com/dlbeer/mspdebug.
- Ensure all paths are correct for your system in the .vscode json files. 
- Ensure paths for AS, CC, OBJCOPY, SIZE, and mspdebug are correct for your system in MAKEFILE.

# Building
Write your code as needed in the asm, src, and include folders. You can compile by issuing "make" or "make debug" for the debug target in a terminal in the project dirctory. Flash to your device by issuing "make flash". If you flash the debug target, it can be debugged by clicking the "start debugging" button in vscode. Issue "-exec memdump [address]" to examine memory in the debug console.
  
