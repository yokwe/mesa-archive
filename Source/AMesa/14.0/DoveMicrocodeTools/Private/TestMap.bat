REM	TestMap.bat

REM	Run this in XDE
REM	MakePC <>PCFormat/d TestMap.bat TestMap.asm TstMpLoc.bat 

Xfile Chdir /Copilot/PCFormat

Xfile Ret TestMap.asm -o
Xfile Ret TstMpLoc.bat -o

Xfile Chdir /copilot/mc

Run Asm86 TestMap.asm debug
Xfile Store TestMap.lst
PAUSE

Run Link86 TestMap.obj TO TestMap.lnk

RUN LOC86 & < TstMpLoc.bat

Xfile Chdir /copilot/mc
Xfile Store TestMap.lnk
Xfile Store TestMap.loc
Xfile Store TestMap.mp2




