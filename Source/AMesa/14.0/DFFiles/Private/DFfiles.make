-- DFfiles.make
-- created: DSC   on  7-Sep-84 17:02:57
-- lastedit:DSC   on  27-Nov-84 11:27:36
-- Not complete..but works ok.
MESACOMP.bcd = compiler
MESABIND = binder

DEFS = DFLibrarian.bcd SModelInterface.bcd DFToolOps.bcd  DFWorldTime.bcd FQ.bcd LeafSubr.bcd DFDeleteInterface.bcd DFSubr.bcd ProcBcds.bcd RStatsSupport.bcd Subr.bcd Transfer.bcd VerifyDFInterface.bcd BringOverInterface.bcd DFUser.bcd Release23.bcd ReleaseInterface DFToolForms.bcd DFVersion.bcd

IMPLS = DFDeleteExecImpl.bcd DFDeleteImpl.bcd DFDiskImpl.bcd DFLibrarianImpl.bcd DFParserImpl.bcd DFSubstImpl.bcd DFToolWindow.bcd DFWorldTimeImpl.bcd FQImpl.bcd LeafSubrImpl.bcd ProcBcdsImpl.bcd RemoteDeleteAllImpl.bcd RStatsDFImpl.bcd RStatsImpl.bcd SModelExecImpl.bcd SModelImpl.bcd SubrImpl.bcd TransferImpl.bcd VerifyDFExecImpl.bcd VerifyDFImpl.bcd BringOverExecImpl.bcd BringOverImpl.bcd DFSubrImpl.bcd DFToolCommands.bcd Release23Impl.bcd ReleaseExecImpl.bcd ReleaseImpl.bcd RStatsSupportImpl.bcd DFToolFormsImpl.bcd DFVersionImpl.bcd



AllOk.DFFiles: BringOver.bcd DFDelete.bcd DFDisk.bcd DFSubstitute.bcd  ReleaseTool.bcd DFTool.bcd ReleaseTool.bcd RemoteDeleteAll.bcd RStats.bcd SModel.bcd VerifyDF.bcd 
= Touch AllOk.DFFiles
-- OldDFTool.bcd took it out of allok.DFfiles
-- Top level components.

BringOver.bcd:  BringOver.config BringOverExecImpl.bcd BringOverImpl.bcd DFParserImpl.bcd DFSubrImpl.bcd  DFWorldTimeImpl.bcd SubrImpl.bcd TransferImpl.bcd 
=	bind BringOver.config

DFDelete.bcd:  DFDelete.config DFDeleteExecImpl.bcd DFDeleteImpl.bcd DFParserImpl.bcd DFSubrImpl.bcd  DFWorldTimeImpl.bcd TransferImpl.bcd SubrImpl.bcd 
=	bind DFDelete.config

DFDisk.bcd:  DFDisk.config DFDiskImpl.bcd DFParserImpl.bcd DFSubrImpl.bcd  DFWorldTimeImpl.bcd SubrImpl.bcd 
=	bind DFDisk.config

DFSubstitute.bcd:  DFSubstitute.config DFSubstImpl.bcd DFParserImpl.bcd DFSubrImpl.bcd DFWorldTimeImpl.bcd SubrImpl.bcd TransferImpl.bcd 
=	bind DFSubstitute.config

OldDFTool.bcd:  OldDFTool.config OldDFToolWindow.bcd DFToolCommands.bcd  DFWorldTimeImpl.bcd BringOverImpl.bcd SModelImpl.bcd VerifyDFImpl.bcd DFDeleteImpl.bcd DFLibrarianImpl.bcd  DFParserImpl.bcd DFSubrImpl.bcd SubrImpl.bcd ProcBcdsImpl.bcd LeafSubrImpl.bcd TransferImpl.bcd 
=	bind OldDFTool.config

DFTool.bcd:  DFTool.config DFToolWindow.bcd DFToolCommands.bcd  DFWorldTimeImpl.bcd BringOverImpl.bcd SModelImpl.bcd VerifyDFImpl.bcd DFDeleteImpl.bcd DFLibrarianImpl.bcd DFParserImpl.bcd DFSubrImpl.bcd SubrImpl.bcd ProcBcdsImpl.bcd LeafSubrImpl.bcd TransferImpl.bcd DFToolFormsImpl.bcd DFVersionImpl.bcd
=	bind DFTool.config

ReleaseTool.bcd:  ReleaseTool.config ReleaseExecImpl.bcd ReleaseImpl.bcd Release23Impl.bcd VerifyDFImpl.bcd  DFParserImpl.bcd DFSubrImpl.bcd  DFWorldTimeImpl.bcd SubrImpl.bcd TransferImpl.bcd  ProcBcdsImpl.bcd LeafSubrImpl.bcd
=	bind ReleaseTool.config

RemoteDeleteAll.bcd:  RemoteDeleteAll.config RemoteDeleteAllImpl.bcd DFParserImpl.bcd DFSubrImpl.bcd  DFWorldTimeImpl.bcd SubrImpl.bcd TransferImpl.bcd  
=	bind RemoteDeleteAll.config

RStats.bcd:  RStats.config RStatsImpl.bcd RStatsDFImpl.bcd RStatsSupportImpl.bcd  ProcBcdsImpl.bcd DFSubrImpl.bcd DFParserImpl.bcd DFWorldTimeImpl.bcd   SubrImpl.bcd TransferImpl.bcd LeafSubrImpl.bcd FQImpl.bcd 
=	bind RStats.config

SModel.bcd:  SModel.config SModelExecImpl.bcd SModelImpl.bcd DFLibrarianImpl.bcd DFParserImpl.bcd DFSubrImpl.bcd DFWorldTimeImpl.bcd  SubrImpl.bcd TransferImpl.bcd 
=	bind SModel.config

VerifyDF.bcd:  VerifyDF.config VerifyDFExecImpl.bcd VerifyDFImpl.bcd ProcBcdsImpl.bcd DFSubrImpl.bcd DFParserImpl.bcd   DFWorldTimeImpl.bcd SubrImpl.bcd TransferImpl.bcd LeafSubrImpl.bcd 
=	bind VerifyDF.config


-- Implementations.

DFDeleteExecImpl.bcd: DFDeleteExecImpl.mesa DFDeleteInterface.bcd DFSubr.bcd Subr.bcd Transfer.bcd 
=	compile DFDeleteExecImpl.mesa

DFDeleteImpl.bcd:  DFDeleteImpl.mesa DFDeleteInterface.bcd DFSubr.bcd Subr.bcd
=	compile  DFDeleteImpl.mesa

DFDiskImpl.bcd:  DFDiskImpl.mesa DFSubr.bcd Subr.bcd
=	compile  DFDiskImpl.mesa

DFLibrarianImpl.bcd:  DFLibrarianImpl.mesa DFLibrarian.bcd DFSubr.bcd Subr.bcd Transfer.bcd
=	compile  DFLibrarianImpl.mesa

DFParserImpl.bcd:  DFParserImpl.mesa DFSubr.bcd Subr.bcd
=	compile  DFParserImpl.mesa

DFSubstImpl.bcd:  DFSubstImpl.mesa DFSubr.bcd Subr.bcd
=	compile  DFSubstImpl.mesa

DFToolWindow.bcd:  DFToolWindow.mesa DFToolOps.bcd Subr.bcd Transfer.bcd DFLibrarian.bcd
=	compile  DFToolWindow.mesa

DFWorldTimeImpl.bcd: DFWorldTime.mesa 
=      compile DFWorldTimeImpl.mesa

DFVersionImpl.bcd: DFVersion.mesa 
=  compile DFVersionImpl.mesa

FQImpl.bcd:  FQImpl.mesa FQ.bcd Subr.bcd Transfer.bcd
=	compile  FQImpl.mesa

LeafSubrImpl.bcd:  LeafSubrImpl.mesa LeafSubr.bcd Subr.bcd Transfer.bcd
=	compile  LeafSubrImpl.mesa

ProcBcdsImpl.bcd:  ProcBcdsImpl.mesa LeafSubr.bcd ProcBcds.bcd Subr.bcd
=	compile  ProcBcdsImpl.mesa

RemoteDeleteAllImpl.bcd:  RemoteDeleteAllImpl.mesa DFSubr.bcd Subr.bcd Transfer.bcd
=	compile  RemoteDeleteAllImpl.mesa

RStatsDFImpl.bcd:  RStatsDFImpl.mesa DFSubr.bcd LeafSubr.bcd ProcBcds.bcd RStatsSupport.bcd Subr.bcd Transfer.bcd
=	compile  RStatsDFImpl.mesa

RStatsImpl.bcd:  RStatsImpl.mesa DFSubr.bcd FQ.bcd LeafSubr.bcd RStatsSupport.bcd Subr.bcd Transfer.bcd
=	compile  RStatsImpl.mesa

SModelExecImpl.bcd:  SModelExecImpl.mesa DFLibrarian.bcd SModelInterface.bcd Subr.bcd  Transfer.bcd 
=	compile  SModelExecImpl.mesa

SModelImpl.bcd:  SModelImpl.mesa DFLibrarian.bcd DFSubr.bcd SModelInterface.bcd
=	compile  SModelImpl.mesa

SubrImpl.bcd:  SubrImpl.mesa  DFWorldTime.bcd
=	compile  SubrImpl.mesa

TransferImpl.bcd:  TransferImpl.mesa Subr.bcd Transfer.bcd
=	compile  TransferImpl.mesa

VerifyDFExecImpl.bcd:  VerifyDFExecImpl.mesa DFSubr.bcd LeafSubr.bcd Subr.bcd Transfer.bcd  VerifyDFInterface.bcd
=	compile  VerifyDFExecImpl.mesa

VerifyDFImpl.bcd:  VerifyDFImpl.mesa DFSubr.bcd LeafSubr.bcd ProcBcds.bcd Subr.bcd Transfer.bcd VerifyDFInterface.bcd
=	compile  VerifyDFImpl.mesa

BringOverExecImpl.bcd:  BringOverExecImpl.mesa BringOverInterface.bcd DFSubr.bcd Subr.bcd Transfer.bcd 
=	compile  BringOverExecImpl.mesa

BringOverImpl.bcd:  BringOverImpl.mesa BringOverInterface.bcd DFSubr.bcd Subr.bcd Transfer.bcd
=	compile  BringOverImpl.mesa

DFSubrImpl.bcd:  DFSubrImpl.mesa DFSubr.bcd DFUser.bcd Subr.bcd Transfer.bcd
=	compile  DFSubrImpl.mesa

DFToolCommands.bcd:  DFToolCommands.mesa BringOverInterface.bcd DFDeleteInterface.bcd DFLibrarian.bcd DFSubr.bcd DFToolOps.bcd LeafSubr.bcd SModelInterface.bcd Subr.bcd VerifyDFInterface.bcd DFLibrarian.bcd
=	compile  DFToolCommands.mesa

Release23Impl.bcd:  Release23Impl.mesa DFSubr.bcd Release23.bcd ReleaseInterface.bcd Subr.bcd
=	compile  Release23Impl.mesa

ReleaseExecImpl.bcd:  ReleaseExecImpl.mesa Subr.bcd Transfer.bcd
=	compile  ReleaseExecImpl.mesa

ReleaseImpl.bcd:  ReleaseImpl.mesa DFSubr.bcd Release23.bcd ReleaseInterface.bcd Subr.bcd Transfer.bcd
=	compile  ReleaseImpl.mesa

RStatsSupportImpl.bcd: RStatsSupportImpl.mesa DFUser.bcd RStatsSupport.bcd Subr.bcd
=	compile RStatsSupportImpl.mesa

DFToolFormsImpl.bcd: DFToolFormsImpl.mesa DFToolForms.bcd DFToolOps.bcd
=	compile DFToolFormsImpl.mesa


SModelInterface.bcd: SModelInterface.mesa DFLibrarian.bcd
=	compile SModelInterface.mesa

DFToolOps.bcd: DFToolOps.mesa DFLibrarian.bcd
=	compile DFToolOps.mesa
