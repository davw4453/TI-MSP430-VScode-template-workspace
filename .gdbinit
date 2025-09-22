set disassemble-next-line on
set print pretty on
set confirm off

# Convenience commands
define regs
	info registers
end

define peripherals
	# Common peripheral addresses (read as 16-bit words)
	print/x *(uint16_t*)0x0120  # WDTCTL
	print/x *(uint16_t*)0x0022  # P1OUT
	print/x *(uint16_t*)0x0021  # P1DIR
	print/x *(uint16_t*)0x0056  # TA0CTL
end

define memdump
	# Usage: memdump 0x0200
	x/16bx $arg0
end

# Connect to remote GDB server (mspdebug)
target extended-remote :2000

load
break main

