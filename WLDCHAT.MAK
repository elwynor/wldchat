#################################################################################
#####                 This makefile generates WLDCHAT.DLL                   #####
#################################################################################
!include $(WGDEV)\src\gcrules.mak

PARSEOPTS = $(PARSEOPTS) -I. -DIS30

VIRDIR = .\GCVIRDAT

DEFILE =

VIRFILES =

DLLLIB =            \
     $(DLLLIB)      \
     wgserver.lib   \
     galgsbl.lib

OBJFILES = \
     wldchat.obj 

start:              \
     $(GCBUILD)     \
     wldchat.dll

wldchat.dll:         \
     $(OBJFILES)    \
     $(DLLLIB)      \
     $(DEFILE)      \
     $(VIRFILES)
     $(LINK) $(LIBCMD) @&&|
$(PRODLL) $(OBJFILES)
$(RUNDIR)\$&
$(RUNDIR)\$&
$(DLLLIB) $(LINKDLL)
$(DEFILE)
|
