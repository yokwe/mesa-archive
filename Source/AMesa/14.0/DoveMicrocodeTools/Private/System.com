$! -- stored as Dove>System.com;
$! -- created on  23-Jul-84 13:37:00
$! -- Used to load Handlers.lnk and Opie.lnk together to create a complete system.
$! -- Outputs System.loc, .mp1, .mp2
$! 
$! -- last edited by:
$! 
$! --    socci.pa          27-Nov-84 17:21:54	:IORegion starts at 2000H.
$! --    socci.pa          15-Oct-84 11:42:53	;Cleanup disk space at the end.
$! --    socci.pa           3-Oct-84 19:02:49	;Added temporary MesaPageMapSegment for testing
$! --    socci.pa          22-Aug-84 15:48:33	;Move IORegion to upper 8K of extra RAM, EEPROMSEGMENT
$! --    socci.pa          17-Aug-84 14:18:31	;Move IORegion down to 2000 to make more room for stacks
$! --    socci.pa           8-Aug-84 15:47:54	;Add IOPELocalRam and EEPromSegment locations
$! --    socci.pa          19-Jul-84 17:18:03	;Took out creation of Opie.obj
$! --    socci.pa          19-Jul-84 10:38:31	;Turned into opieload.com
$! --    socci.pa          16-Jul-84 19:29:09 	;Re-arranged list of sources
$! --    socci.pa          13-Jul-84 19:35:48 	;Added new files
$! --    murage.pa         27-Jun-84 16:57:29 	;Opie Version 1.
$!  
$!
$! Opie.lnk Handlers.lnk
$!
$LINK86 Opie.lnk,Handlers.lnk to System.lnk
$!
$LOC86 System.lnk to System.loc ADDRESSES (SEGMENTS (IOPELOCALRAM(0H),FakeMesaPageMapSeg(11F00H),EEPROMSEGMENT(11F80H),-
IOPEInROM(10000H),IORegion(2000H) )) -
ORDER (SEGMENTS (IOPEInROM, IOPEInRAM))
