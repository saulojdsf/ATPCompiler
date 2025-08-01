#
# In all cases, change disk unit and directories as you need
#
FC = c:\mingw\bin\g77
CC = c:\mingw\bin\gcc
CCX = CC
AS = c:\mingw\bin\as
DLLTOOL = c:\mingw\bin\dlltool
DLLWRAP = c:\mingw\bin\dllwrap

#DEBUG = -O2 -DUNDERSCORE
#FFLAGS = $(DEBUG)
#
# OBJ= list of objects to be linked directly, no part of .dll
#
OBJ =  dimdef.o newmods.o comtac.o devt69.o usegedll.o fgnmod.o usernl.o analyt.o usrfun.o hopcod.o user10.o nlelem.o user96.o userline.o cfun.o crandom.o cmodel.o
# list of objects and libraries to be linked, .dll excluded
#
# if you need graphics, use this line
LDFLAGS = $(OBJ) tpbig.a dismg7.a -luser32 -lgdi32 -lcomdlg32 
# if you need no graphics, use this line
# LDFLAGS = $(OBJ) tpbig.a dislin.a -luser32 -lgdi32 -lcomdlg32
exeext = .exe
#
# Various targets to build.
#
DLL_NAME = atpdll.dll
DLL_EXP_LIB = atpdll.a
DLL_EXP_DEF = atpdll.def

TESTPROGS = atp_exe$(exeext)
all: $(DLL_NAME) $(TESTPROGS)
#
# sources, objects, etc.
#
SRCS  = $(wildcard *.f)
OBJS  = $(OBJS:.f=.o)
#
# DLL related variables. These are used when building the DLL. See later.
#
# Must define BUILDING_DLL when building the DLL. Otherwise import/exports
# will not work correctly. See dllclass.h for more info.
#
DLL_CFLAGS = -DBUILDING_DLL=1
# any special flags that you need to pass to the F77 compiler when building
# the DLL. (lots of software need _DLL defined).
#
DLL_FFLAGS =
# The default entry point defined by dllwrap; the default user callback
# is DllMain, and there is stub in dllinit.c.
#
DLL_LDFLAGS =
# any extra libraries that your DLL may depend on.
#
DLL_LDLIBS =
#
# your sources etc that go into the DLL.
#
DLL_SRCS = fromt69.f funcion.f
DLL_OBJS = fromt69.o funcion.o
##
# Making DLL
##
# Note that we let dllwrap create both the DEF and IMPORT library in
# one shot. No need to run dlltool anymore.
DLLWRAP_FLAGS = --export-all --output-def $(DLL_EXP_DEF) \
	--implib $(DLL_EXP_LIB) \
	--driver-name $(FC)
#
$(DLL_NAME) $(DLL_EXP_DEF) $(DLL_EXP_LIB): $(DLL_OBJS)
	$(DLLWRAP) $(DLLWRAP_FLAGS) -o $(DLL_NAME) \
	    $(DLL_OBJS) $(DLL_LDFLAGS) $(DLL_LDLIBS)

# making exec
#
atp_exe$(exeext): $(OBJ) $(DLL_EXP_LIB)
	$(FC) -o $@ $(CXXFLAGS) $(LDFLAGS) -L./ -latpdll  
#
.f.o:
	$(FC) -c $(DLL_FFLAGS) $(FFLAGS) -o $@ $<
#
# Note that we omit the $(DLL_CFLAGS) for client programs.
#usedll.o: %o: %f
	$(FC) -c -o $@ $<
#
clean:
#	-rm -f $(OBJS) $(DLL_NAME) $(DLL_EXP_LIB) $(DLL_EXP_DEF) $(TESTPROGS)
	del $(OBJS) $(DLL_NAME) $(DLL_EXP_LIB) $(DLL_EXP_DEF) $(TESTPROGS)
