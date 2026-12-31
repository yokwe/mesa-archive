{
 --	Copyright (C) 1984 by Xerox Corporation.  All rights reserved.
 --
 -- ReadLink.mc, AYC   ,  7-Nov-84 18:44:07
 --
 --
 -- to Read to a Sirius Link Register(n):
 --
 -- write the microcode instruction
 --	any LnDisp at ReadLink[0FE7], GOTO[ReadLink+1]
 -- then, start Sirius with
 --	NIA = ReadLink[0FE7], NIAp2Hold = ReadLink+1[0FE8]
 --
}


{
 --
 -- This section is in KernelOverlay.mc
 --
}
 
ReadLink:
	Noop, {LnDisp;   substitute LnDisp for n IN[0..4) }, at[0FE8];
	Noop, DISP4[LinkBase], at[0FE9];
	
WriteMBox:
	MAR ← aMailBox, Write, c1, at[0FEA];
	MDR ← dKernel, GOTO[Return], c2, at[0FEB];

Return:	Noop, GOTO[Wait], c3, at[0FEC];
Wait:	Noop, GOTO[Wait], at[0FED];
PopIB:	Noop, PopIB, GOTO[Wait], at[0FEE];
	Noop, at[0FEF];

{
 --
 -- Overlay section
 --
}

LinkBase:
	dKernel ← 0, GOTO[WriteMBox], at[0FF0];
	dKernel ← 1, GOTO[WriteMBox], at[1, 10, LinkBase];
	dKernel ← 2, GOTO[WriteMBox], at[2, 10, LinkBase];
	dKernel ← 3, GOTO[WriteMBox], at[3, 10, LinkBase];
	dKernel ← 4, GOTO[WriteMBox], at[4, 10, LinkBase];
	dKernel ← 5, GOTO[WriteMBox], at[5, 10, LinkBase];
	dKernel ← 6, GOTO[WriteMBox], at[6, 10, LinkBase];
	dKernel ← 7, GOTO[WriteMBox], at[7, 10, LinkBase];
	dKernel ← 8, GOTO[WriteMBox], at[8, 10, LinkBase];
	dKernel ← 9, GOTO[WriteMBox], at[9, 10, LinkBase];
	dKernel ← 0A, GOTO[WriteMBox], at[0A, 10, LinkBase];
	dKernel ← 0B, GOTO[WriteMBox], at[0B, 10, LinkBase];
	dKernel ← 0C, GOTO[WriteMBox], at[0C, 10, LinkBase];
	dKernel ← 0D, GOTO[WriteMBox], at[0D, 10, LinkBase];
	dKernel ← 0E, GOTO[WriteMBox], at[0E, 10, LinkBase];
	dKernel ← 0F, GOTO[WriteMBox], at[0F, 10, LinkBase];
