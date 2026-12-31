Sender: Holly Wanless:OSBU North:Xerox
Date:  9 Mar 89 11:26:03 +0900 (Thursday)
Subject: XDE 6.0 Release Message (LONG MSG)
From: XDEConsultants
To: MesaUsers:All Areas
cc: LMaher, Herz, Luckman:OSBU:RX, GT:OSBU:RX
Reply-to: XDEConsultants:All Areas



XDE 6.0 has completed system and Beta test and is now officially released. This is essentially the same software that is sent to the University Grant sites and commercial customers, but this message only concerns the internal version of the release. Please upgrade as soon as possible, since support for earlier releases cannot be guaranteed indefinitely.

XDE 6.0 consists of:
	 Mesa 14.0
	 Pilot 14.0
	 ViewPoint 2.0 (BWS 4.3.1) programming interfaces and tools
	 C 14.0  (Commercial Languages)
	 Arpa (TCP/IP) 14.0 

In addition to the above components, XDE 6.0 is primarily dependent on Services 8.0, containing the Services 8.0 interfaces and communication stubs, with the exceptions of
   1) Mailing, which depends on Services 8.2 interfaces and stubs
   2) a modified version of the Services 8.0.12 Filing Stub.

New features for this release include the demise of the CoPilot debugger and bootfile, the exclusive use of Sword (same-world debugger), MDS (main data space) relief, support for cartridge tape, enhancements to the TCP/IP interfaces and tools, expansions to the ViewPoint Document interfaces, and new interfaces to the following ViewPoint applications: Pro Illustrator, Converter, Terminal Emulations.

Complete documentation of new features is found in the documents listed under
WHERE TO GET DOCUMENTATION.

This message has 6 parts:

WHERE TO GET SOFTWARE
WHERE TO GET DOCUMENTATION & TRAINING MATERIALS
HARDWARE REQUIRED
BUG REPORTS
QUESTIONS
UNSUPPORTED SOFTWARE (HACKS)


1.  WHERE TO GET SOFTWARE:

1.1  Release directories for XDE 6.0 are:

  a.  Mesa 14.0:
      [BitBucket:OSBU North:Xerox]<Mesa>14.0> - Mesa 14.0 microcode,
          bootfiles, tools and related files; source and object files
	  for Mesa interfaces.
       
  b.  Pilot 14.0:
      [BitBucket:OSBU North:Xerox]<Pilot>14.0> - Pilot 14.0 microcode,
          bootfiles, tools and related files; source and object files
	  for Pilot interfaces. 
       
  c.  BWS 4.3.1 (no release directory; use archive directory):
      [UH:OSBU South:Xerox]
  	  <ABasicWS>4.3.1>Public>    - VP 2.0 bootfile
	            4.3.1>Data >     - data files
	  <ABasicWS>4.3>Public>      - public interfaces & tools
		       
   d. ViewPoint 2.0 Application Interfaces:
      [Bitbucket:OSBU North:Xerox]<VPApplDefs>2.0>
       -- Interfaces to the VP Document Editor, Illustrator graphics,
	  Terminal Emulator, Converter, Cusp Buttons, Equations, charts
	  and tables, etc.
      
      
   e.  TCP/IP (Arpa) tools and protocols
       [Bitbucket:OSBU North:Xerox]<Arpa>14.0>  -- Arpa tools; source
	     and object files for interfaces
       
   f.  CommercialLanguages (C and Fortran):
	
	This release is different from most internal
	releases because we must charge for some of the software.  

	The basis for the Commercial Language tools is the Portable C
	Compiler and other software from the Berkeley 4.2 Software
	Distribution, derived in turn from AT&T software.  Xerox'
	agreement with AT&T requires that we submit quarterly reports
	giving the number of copies of the sublicensed product that we 
	have furnished to customers or put into use on our own CPU's during
	the quarter being reported.  Xerox must pay a $60 royalty for each
	copy of the product.
	
	To receive the commercial language products you must first agree
	to the conditions of the AT&T sublicensing agreement and submit a 
	budget center transfer agreement for the $60 per copy royalty. 
	
	The agreement & instructions can be found on:
	    [Hal:OSBU North:Xerox]<XDE Public>
	        CommercialLanguagesTransferAgreement.ip
        
	Retrieve and print this agreement, fill it out, have it signed by
	someone with budget center authority, and return it to Linda Maher
	at Mail Stop SV403. Once your transfer agreement has been received,
	you will be given access to
            [Bitbucket:OSBU North:Xerox]<CommercialLanguages>14.0>

        If you paid the royalty fee during the XDE 5.0 release, you will
	automatically have access to the XDE 6.0 version of C. You do not
	need to pay the royalty fee twice.


1.2  Archive directories for XDE 6.0 are:

   a.  Mesa 14.0:
       [Peabody:OSBU North:Xerox]<AMesa>14.0>  - implementation files used
		to develop Mesa 14.0
       				<AMesa>14.0>DF>  - DFs describing Mesa 14.0
       
   b.  Pilot 14.0:
       [Dino:OSBU North:Xerox]<APilot>14.0> - implementation files used
		 to develop Pilot 14.0
			      <APilot>14.0>DF> - DFs describing Pilot 14.0
       
   c.  BWS 4.3.1:
       [UH:OSBU South:Xerox]<ABasicWS>4.3> - implementation files used
       		 to develop BWS 4.3.1
       			    <ABasicWS>4.3.1>DF> - DFs describing BWS 4.3.1
    
   d.  ViewPoint 2.0 Application Defs:   
       [Princeton:OSBU South:Xerox]<ABasicDocs>3.0>  - sources for 
	 	ViewPoint Document interfaces (DocInterchangeDefs, etc.) 
		
       [Pitzer:OSBU South:Xerox]<AFC>2.0>	- source and object files 
       		for Converter interfaces
		
       [Pitzer:OSBU South:Xerox]<AEmTTY>2.0>	- source and object files 
       		for Terminal emulator interfaces

       [Columbia:OSBU South:Xerox]<AIllustrator>2.0>Public>  - sources and
       		symbols for IllustratorInterchangeDefs


   e.  CommercialLanguages 
       [Odie:OSBU North:Xerox]<APCC>14.0>  and  <APCC>14.0>DF>
       -- see above section on CommercialLanguages for access restriction
       -- There is a separate & very expensive fee that must be paid for
          access to the source code. See Jerry <Swick:OSBU North:Xerox>
	  for details.
   
   f.  TCP/IP and Arpa tools and protocols
          [Odie:OSBU North:Xerox]<AArpa>14.0>     - 14.0 Arpa tools and
		interface implementations
				AArpa>14.0>DF>    - 14.0 Arpa DFs
	     
      
1.3  Dependent software:
  
    XDE 6.0 is dependent on Services 8.0, plus the Pilot version of the 
    Services 8.0.12 Filing stub, which was included for compatibility with
    the Filing 5 protocol.  The Services 8.2 Mailing interfaces and stubs are 
    also used in XDE 6.0.
    
    Symbols for Services components are on:
    [UCB:OSBU South:Xerox]<AServices>8.0> and [Dino:OSBU North:Xerox]<APilot>14.0>.
    If you are trying to debug Pilot/Mesa software, you should use the DFs on
    APilot to tell you where to get the correct modules, because some Services
    components were recompiled by the Pilot group and version mismatches will
    occur if you use the wrong versions.


2.  WHERE TO GET DOCUMENTATION & TRAINING MATERIALS:

 2.1. Ordering Manuals
   
   You may print your own documentation if you wish, but to save printer wear,
   time, expense, and trouble, we encourage you to order printed & bound copies
   from Linda Maher, <LMaher:OSBU North:Xerox>. She will supply you with
   the manuals you need and charge the cost to your budget center. You may
   order complete manuals (in binders) or, for the XDE User Guide and the
   Mesa Language Manual, you may also order just the 6.0 update package
   (shrink-wrapped chapters, no binder).
   
   To order manuals, retrieve & print the following transfer agreement, fill it
   out, have it signed by someone with budget center authority, and return it
   to Linda Maher at mail stop SVHQ 403. The transfer agreement is located
   as both an interpress master and ViewPoint document on:
	[Hal:OSBU North:Xerox]<XDE Public>
	    XDE6.0DocumentationTransferAgreement.ip
	    XDE 6.0 Documentation Transfer Agreement
		
 2.2. Updating Manuals
   
   For those of you who are updating XDE 5.0 manuals (Fall 1986), there
   is a document called

       6.0DocumentationChanges.doc
       6.0DocumentationChanges.ip   -- Interpress master

   on [Bitbucket:OSBU North:Xerox]<Documentation>Release 6.0>

   which describes changes to the documentation for XDE 6.0.  It will help
   you decide which chapters you need to print in order to update your
   existing manuals, or if ordering complete new manuals would be easier.

 2.3. Published Documentation Locations
   
   XDE training materials are on 
      [Bitbucket:OSBU North:Xerox]<Training>
      	  MesaCourse>
	  Tutorials>          -- online XDE tutorials
	  Tutorials Manual>   -- hardcopy of online tutorials
	  ViewPointProgrammingCourse>
	     
   All other XDE 6.0 release documentation is on 
      [Bitbucket:OSBU North:Xerox]<Documentation>Release 6.0>
          6.0DocumentationChanges.doc, .ip
      	  Interpress>		   -- printable Interpress masters
	  Text>			   -- original ViewPoint documents
	  
   The Release 6.0 documentation set consists of the following manuals:

       Opening (NS) connection to Bitbucket:OSBU North:Xerox ... Done.
       Documentation/Release 6.0/Interpress/
	  Assembler Reference Manual!1         15-Jul-88 11:31:56 PDT
	  C Reference Guide!1                  26-Apr-88 20:05:46 PDT
	  Mesa Language Manual!1               15-Jul-88 11:31:56 PDT
	  Mesa Processor Principles of Operation!1  13-Jul-84 16:05:06 PDT
	  Mesa Programmers Manual!1             1-Mar-89 11:33:57 PST
	  Pilot Programmers Manual!1           25-Aug-87 17:19:17 PDT
	  Project Mgt. System Admin. Guide!1    4-Jan-89 17:51:31 PST
	  Project Mgt. Tools Guide!1           26-Apr-88 20:05:46 PDT
	  Services 8.0 Programmers Guide!1     17-Aug-84  9:36:55 PDT
	  Supplement to VP Programmers Manual!1  15-Jul-88 11:31:56 PDT
	  ViewPoint Programmers Manual!1       26-Apr-88 20:05:46 PDT
	  ViewPoint Programming Tools Guide!1   1-Dec-88 11:30:41 PST
	  XDE 6.0 Release Document - 6085!1    16-Jan-89 10:14:56 PST
	  XDE 6.0 Release Document - 8010!1    16-Jan-89 10:22:56 PST
	  XDE Tutorials Manual!1               26-Apr-88 20:05:46 PDT
	  XDE User Guide!1                      1-Dec-88 11:30:41 PST
	  XDE: Concepts & Principles!1         15-Jul-88 11:31:56 PDT
	 Total of 17 files

"Proj. Mgt" (Project Management) means Adobe & Librarian. "Supplement to the ViewPoint Programmer's Manual" contains overflow from the VPM, specifically the Converter and Terminal Emulation interfaces. Please read "6.0DocumentationChanges" for a complete description of what is new in the manuals listed above.


 2.4. Other Documentation   
   
  Much of the following documentation is superceded by
  the manuals listed above, in the folder
	[Bitbucket:OSBU North:Xerox]<Documentation>Release 6.0>
  This section concerns documentation that occurred during the
  release cycle and still may be of interest to programmers.
   
   > Additional Mesa 14.0 documentation is stored on 
        [BitBucket:OSBU North:Xerox]<Mesa>14.0>Doc>
   
   > Additional Pilot 14.0 documentation is stored on 
        [BitBucket:OSBU North:Xerox]<Pilot>14.0>Doc>

   > Additional BWS 4.3.1 documentation is stored on:
        [UH:OSBU South:Xerox]<ABasicWS>4.3.1>Doc>
    
   > Additional TCP/IP & Arpa tools documentation is stored on
         [Odie:OSBU North:Xerox]<AArpa>14.0>Doc>
	    
   > Additional C documentation is stored on
         [Bitbucket:OSBU North:Xerox]<CommercialLanguages>14.0>Doc>
		C14.0ReleaseMessage.doc
		CInstallation.doc
		CRestrictions.doc
   
   > Release Tool, DF Tool, and Network Monitoring tools documentation 
     is stored on:
        [Bitbucket:OSBU North:Xerox]<MesaCatalog>
     Documents of particular interest are:
         DFExperience.ip, .vp
	 DFReferenceSheet.ip, .vp
	 DFSoftwareManual.ip, .vp
	 ReleaseToolsReferenceManual.ip, .vp    
	 EtherMonitors.ip
	

	 
3. HARDWARE REQUIRED
  
  	No changes to Dandelion or Daybreak hardware are needed to run XDE 6.0.
        For Dandelions, version 3.0 EPROMs (or later) however, are needed to boot
        from the Ethernet.

	Users should have IOP EPROMs version 6.0 dated 17-Sep-85 14:56:18 PDT for
	a 6085 B0/B1 machine and 1-Oct-85 13:38:14 PDT for a B2 machine.
	B2 machines can be distinguished by the expansion connector to be
	found on the back side on the MPB (C3) board.  There is no connector
	on the MPB boards of B0 or B1 machines.
	
	TCP/IP Users: 6085s manufactured before approximately Sept. 1986
	cannot receive odd length ethernet packets without a change of EPROMs. 
	The part numbers of the new EPROMs, which can now be ordered, are
	537E01651 and 537E01661.
  
 	As for earlier releases, XDE 6.0 supports neither 384K byte machines with
	an LF display nor Dolphins. 

4.  BUG REPORTS 

  a.  Mesa, Pilot, C, TCP/IP:
   
     > If you have access to the Adobe (AR) System
            System Software:OSBU North:Xerox 
       please use this mechanism to submit ARs. Please be sure to
       indicate Dandelion or Daybreak in the Hardware field of your
       AR, and specify the version as "14.0". Please submit ARs against
       Sword to System: Mesa Tools, Subsystem: Sword (not Subsystem: Debugger).
      
     > If you do not have access to the System Software Adobe System, please 
       send problem reports to XDEConsultants:All Areas:Xerox.
  
	
  b.  BWS, VP application interfaces:
  
     > Bugs should be reported using the Adobe (AR) System
            Workstation:OSBU South:Xerox
      with the version as "BWS4.3.1" or the appropriate VP application
      interface version, taken from the archive directories listed above.
      ARs against the ViewPoint Programmer's Manual are encouraged.


5.  QUESTIONS

  Consulting lists:
  
     > XDEConsultants:All Areas:Xerox is for questions about using
       or programming in XDE (Mesa, C, XDE)
       For Mesa programming class schedules, message LMaher:OSBU North:Xerox.

     > BWSConsultants:All Areas:Xerox is for questions about
       programming for BWS or ViewPoint (Basic Workstation and Applications)
       For BWS programming class schedules, message LMaher:OSBU North:Xerox.
     
     > InterchangeConsultants:All Areas:Xerox is for questions about
       programming with the *Interchange interfaces for ViewPoint
       (DocInterchange, TableInterchange, GraphicsInterchange, etc.)
       For programming class schedules, message LMaher:OSBU North:Xerox.
     
     > VPUserConsultants:All Areas:Xerox is for questions on using,
       installing, or booting ViewPoint.  PLEASE TRY YOUR LOCAL
       SYSTEM ADMINISTRATOR OR SUPPORT GROUP FIRST
          
     > ServicesConsultants:All Areas:Xerox is for services (stubs)
       programming and general questions about Network Services.
       For USER questions, PLEASE TRY YOUR LOCAL SA OR SUPPORT GROUP FIRST
     
     > TypefounderSupport:All Areas:Xerox is for questions about using
       Typefounder tools and submitting reports of problems.
       
     > CINSupport:All Areas:Xerox is for Corporate Internet help
       (mail system problems, DL questions)

    
  Discussion lists (send questions to the lists above):
  
     > MesaFolkLore:All Areas:Xerox is for sharing information about useful
       techniques and insights regarding XDE. XDE Consultant's Digests
       are announced to this list.
       
     > MesaUsers:All Areas:Xerox is for distribution of official information
       about Mesa/Pilot releases, and reaches all users and programmers of Mesa
       and Pilot. It has very wide distribution and should be used responsibly.
       Please send questions to the appropriate consultants list, NOT to
       this list.
       
     > CUsers:OSBU North:Xerox is for tips and discussion of the C
       language tools and interfaces.
     
     > TCP-IPUsers:OSBU North:Xerox is for discussion of the
       TCP/IP protocols and Arpa tools.
     
     > SwordUsers:OSBU North:Xerox is for sharing information about useful
       techniques and insights regarding Sword (Same WORld Debugger)
     
     > TypefounderInterest:All Areas:Xerox is for sharing
       information about the Typefounder font production software.
       
     > PhoenixClients:OSBU South:Xerox is for discussion of BWS
       programming, tips and hints. BWS digests are announced to this DL.     


6.  UNSUPPORTED SOFTWARE (HACKS)

There are a number of unsupported utilities (hacks) compatible with XDE 6.0. They are mentioned in this message because of their compatibility with the release, but it is not implied that they are in any way officially supported. For questions about their use, please use the appropriate distribution lists.

     > Messages about XDE hacks should be sent to the distribution 
      list MesaHacks:All Areas:Xerox. The conventions for hacks are
      described in [Goofy:OSBU North:Xerox]<Hacks>14.0>Doc>HackRules.doc.
      If you have a question about a specific hack, please try to contact
      the owner before querying this DL.
      
     > Messages about ViewPoint hacks should be sent to
       BWSHacks:All Areas:Xerox. The conventions for hacks are
       described in
       [Alt:OSBU North:Xerox:Xerox]<BWSHacks>
          BWSHacksRules.doc
	  HowToRunHacks.doc
       As with MesaHacks, please try to query the owner before asking the DL.

      > XDE hacks are on:
  	[Goofy:OSBU North:Xerox]<Hacks>
	    14.0>
	    12.3>
	    12.0>
	    11.1>
	    
	The 11.1, 12.0 and 12.3 directories may contain hacks that will not 
	run in 14.0, or there may be more recent versions in the 14.0 directory.
	Always use the latest version.
      
      > ViewPoint hacks are on:
  	[Alt:OSBU North:Xerox:Xerox]<BWSHacks>
	     4.0>
	     4.1>
	     4.2>
	     4.3>
	
	The 4.0, 4.1 and 4.2 directories may contain hacks that will not 
	run in BWS 4.3/VP 2.0, or there may be more recent versions in the
	4.3 directory. Always use the latest version.
      
      > Ported C/Unix hacks are on
        [Bitbucket:OSBU North:Xerox]<CommercialLanguages>14.0>UnixTools>
	(see WHERE TO GET SOFTWARE, CommercialLanguages, for access restriction
	information)



Please send any questions or comments about this message to XDEConsultants:All Areas:Xerox.

-- The XDE Support Team
