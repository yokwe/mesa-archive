{
 ResetMapDicentra.mc, HGM, 12-Oct-82 20:30:44
 
 Description: Reset map overlay,
 Author: PXJ   ,
 Created: April 3, 1980,
 Last Edited: PXJ   , April 6, 1980  4:41 PM}

Reserve[0, Sub[KBufferExtenLoc, 1]];
Reserve[Add[KBufferExtenEnd, 1], Sub[KBufferLoc, 1]];
Reserve[Add[KBufferEnd, 1], 0FFF];

{Sets all locations in the map to vacant, 60'x.}

KBuffer:
	RHrK← 1,					c1, at[KBufferLoc];
	rK← 40, {16K map}				c2;
	rK← rK LRot8,					c3;


Zap:	MAR← [RHrK, rK+0], ZeroBr,			c1;
	MDR← 60, BRANCH[$, Done],			c2;
	rK← rK-1, GOTO[Zap],				c3;

Done:	DebA← 0, GOTOABS[KWaitLoc],			c3;

