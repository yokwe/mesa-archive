$!
$!  file: REMHEADS.COM
$!
$!	Bowers.PA	 7-Jan-85 16:17:49
$!	Bowers.PA	 5-Dec-84 10:50:31
$!	Bowers.PA	 4-Dec-84  9:59:55
$!	Bowers.PA	 3-Dec-84 18:58:44
$!	Bowers.PA	11-Sep-84 14:19:52
$!
$ link86 HandInit.obj, rhlink.lnk, RHTest.obj, FakeDisk.obj, IORDisk.obj to Handlers.lnk
$ @system.com
$ loc86 System.lnk to remheads.lm addresses -
(segments(IOPELOCALRAM(0H),EEPROMSEGMENT(11F80H),IOPEInROM(10000H),IORegion(2000H)))
