-- Chat.makefile
-- BGY     	20-Feb-85 14:47:22


Chat.bcd: Chat.config GateStubConfig.bcd ChatImpl.bcd ChatErrors.bcd 
= Binder Chat.config

ChatImpl.bcd: ChatImpl.mesa AddressTranslation.bcd Ascii.bcd CH.bcd CmFile.bcd Context.bcd Environment.bcd Exec.bcd Format.bcd FormSW.bcd GateStream.bcd Heap.bcd Process.bcd Put.bcd NetworkStream.bcd ChatOps.bcd Profile.bcd Selection.bcd Stream.bcd String.bcd System.bcd TextSW.bcd TextSource.bcd TIP.bcd Tool.bcd ToolWindow.bcd TTY.bcd TTYServiceTypes.bcd TTYSW.bcd UserInput.bcd UserTerminal.bcd Window.bcd RS232CEnvironment.bcd 
= Compiler ChatImpl.mesa

ChatOps.bcd: ChatOps.mesa AddressTranslation.bcd CH.bcd Format.bcd GateStream.bcd Stream.bcd System.bcd TTY.bcd TTYServiceTypes.bcd Window.bcd 
= Compiler ChatOps.mesa

ChatErrors.bcd: ChatErrors.mesa AddressTranslation.bcd CH.bcd GateStream.bcd Stream.bcd NetworkStream.bcd ChatOps.bcd 
= Compiler ChatErrors.mesa
