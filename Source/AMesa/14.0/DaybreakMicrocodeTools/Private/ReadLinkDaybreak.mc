{ReadLinkDaybreak.mc, JoM    , 10-Jan-85 16:42:48

File name:  <Workstation>mc>ReadLinkOverlay.mc
 Description: Read Link overlay,
 Author: PXJ   ,
 Created: 26 Sept 1979,
 Last Edited: PXJ   , February 6, 1980  1:55 PM}

Reserve[0, Sub[KBufferExtenLoc, 1]];
Reserve[Add[KBufferExtenEnd, 1], Sub[KBufferLoc, 1]];

{KBuffer extends to the end of control store}

{  ReadLinkOverlay	}
KBuffer:	L0Disp,						c1, at[KBufferLoc];
		DISP2[KLink],					c2, at[0FF5];

KLink7:		DebA← 0, GOTOABS[KWaitLoc],			c*, at[0FF7];
KLinkB:		DebA← 0, GOTOABS[KWaitLoc],			c*, at[0FFB];
KLink:		DebA← 0, GOTOABS[KWaitLoc],			c*, at[0FFC];
		DebA← 1, GOTOABS[KWaitLoc],			c*, at[0FFD];
		DebA← 2, GOTOABS[KWaitLoc],			c*, at[0FFE];
KLinkF:		DebA← 3, GOTOABS[KWaitLoc],			c*, at[0FFF];

{ Read Link [0]	}
		BRANCH[KLink7, KLinkF, 7],			c2, at[KBufferExtenLoc];

{ Read Link [1]	}
		BRANCH[KLinkB, KLinkF, 0B],			c2, at[Add[1, KBufferExtenLoc]];

	{END [KStart];}
