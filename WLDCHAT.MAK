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

!if $(OS) == WG2
DLLLIB = $(DLLLIB) $(BORLAND)\lib\mathh.lib ${DOSEXT}\bc4\lib\phapi.lib
MATHDLL = $(DOSEXT)\bc4\lib\fpdmy
DEFILE = $(WGLIBDIR)\mathdef.def
!endif

OBJFILES = \
     ${TEMPDIR}\wldchat.obj 

start:              \
     $(GCBUILD)     \
     wldchat.dll

wldchat.dll:         \
     $(OBJFILES)    \
     $(DLLLIB)      \
     $(DEFILE)      \
     $(VIRFILES)
     $(LINK) $(LIBCMD) @&&|
$(PRODLL) ${MATHDLL} $(OBJFILES)
$(RUNDIR)\$&
$(RUNDIR)\$&
$(DLLLIB) $(LINKDLL)
$(DEFILE)
|
