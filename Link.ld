MEMORY
{
	FLASH (rx) : ORIGIN = 0x00000000, LENGTH = 48K
	SRAM (xrw) : ORIGIN = 0x20000000, LENGTH = 16K
}

__stack_size = 256;
BLOCK_SIZE = 1024;

SECTIONS
{
	.text :
	{
		. = ALIGN(4);
		KEEP(*(SORT_NONE(.text.boot)))
		*(.text)
		*(.text*)
		. = ALIGN(4);
	} >FLASH AT>FLASH

	.dalign :
	{
		. = ALIGN(4);
		PROVIDE(__data_vma = .);
	} >SRAM AT>FLASH

	.dlalign :
	{
		. = ALIGN(4);
		PROVIDE(__data_lma = .);
	} >FLASH AT>FLASH

	.data :
	{
		KEEP(*(SORT_NONE(.data.vector)))
		*(.data)
		*(.data*)
		. = ALIGN(4);
		PROVIDE(__data_end = .);
	} >SRAM AT>FLASH

	.rodata :
	{
		. = ALIGN(4);
		*(.rodata)
		*(.rodata*)
		. = ALIGN(1024);
		*(.user.block)
		. = ALIGN(1024);
		. = ALIGN(4);
	} >FLASH AT>FLASH

	.bss (NOLOAD) :
	{
		. = ALIGN(4);
		PROVIDE(__bss_start = .);
		*(.bss)
		*(.bss*)
		*(.sbss)
		*(.sbss*)
		. = ALIGN(4);
		PROVIDE(__bss_end = .);
		PROVIDE(FORTH_RAM_START = . + 4);
	} >SRAM AT>FLASH


	PROVIDE(__global_pointer$ = (ORIGIN(SRAM) + 0x800));
	PROVIDE(__stack_top = (ORIGIN(SRAM) + LENGTH(SRAM) - 4));
	PROVIDE(__stack_bottom = __stack_top - __stack_size);
	PROVIDE(BLOCK_RAM_END = __stack_bottom - 4);
	PROVIDE(BLOCK_RAM_START = BLOCK_RAM_END - BLOCK_SIZE);
	PROVIDE(FORTH_RAM_END = BLOCK_RAM_START - 4);
}
