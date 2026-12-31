{
 --	Copyright (C) 1984 by Xerox Corporation.  All rights reserved.
 --
 -- WriteLink.mc, AYC   ,  7-Nov-84 18:45:16
 --
 --
 -- to Write to a Sirius Link Register(n):
 --
 -- write the microcode instruction
 --	any Ln ← c at LinkTable+c[0FEF+c], GOTO[LinkTable+c+1 or 0FEF+c+1]
 -- then, start Sirius with
 --	NIA = LinkTable+c[0FEF+c], NIAp2Hold = LinkTable+c+1[0FEF+c+1]
 --
}

{
 --
 -- This section is in KernelOverlay.mc
 --
}
 
ReadLink:
	Noop, {LnDisp;   substitute LnDisp for n IN[0..4) }, at[0FE8];
	Noop, DISP4[LinkTable], at[0FE9];
	
WriteMBox:
	MAR ← aMailBox, Write, c1, at[0FEA];
	MDR ← dKernel, GOTO[Return], c2, at[0FEB];

Return:	Noop, GOTO[Wait], c3, at[0FEC];
Wait:	Noop, GOTO[Wait], at[0FED];
PopIB:	Noop, PopIB, GOTO[Wait], at[0FEE];

LinkTable:
	Noop, GOTO[Wait], {Ln ← 0}, at[0FEF];
	Noop, GOTO[Wait], {Ln ← 1}, at[0FF0];
	Noop, GOTO[Wait], {Ln ← 2}, at[0FF1];
	Noop, GOTO[Wait], {Ln ← 3}, at[0FF2];
	Noop, GOTO[Wait], {Ln ← 4}, at[0FF3];
	Noop, GOTO[Wait], {Ln ← 5}, at[0FF4];
	Noop, GOTO[Wait], {Ln ← 6}, at[0FF5];
	Noop, GOTO[Wait], {Ln ← 7}, at[0FF6];
	Noop, GOTO[Wait], {Ln ← 8}, at[0FF7];
	Noop, GOTO[Wait], {Ln ← 9}, at[0FF8];
	Noop, GOTO[Wait], {Ln ← A}, at[0FF9];
	Noop, GOTO[Wait], {Ln ← B}, at[0FFA];
	Noop, GOTO[Wait], {Ln ← C}, at[0FFB];
	Noop, GOTO[Wait], {Ln ← D}, at[0FFC];
	Noop, GOTO[Wait], {Ln ← E}, at[0FFD];
	Noop, GOTO[Wait], {Ln ← F}, at[0FFE];
	Noop, GOTO[Wait], at[0FFF];


