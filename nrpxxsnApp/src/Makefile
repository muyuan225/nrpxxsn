TOP=../..
include $(TOP)/configure/CONFIG
#----------------------------------------
#  ADD MACRO DEFINITIONS BELOW HERE

# Use typed rset structure (see 3.16.1 release notes)
USR_CPPFLAGS += -DUSE_TYPED_RSET

# Build an IOC support library
#LIBRARY_IOC += nrpxxsnSupport

# Link locally-provided code into the support library,
# rather than directly into the IOC application, that
# causes problems on Windows DLL builds
#nrpxxsnSupport_SRCS += dbSubExample.c
#nrpxxsnSupport_SRCS += initTrace.c
#nrpxxsnSupport_SRCS += subroutines.c

#nrpxxsnSupport_LIBS += $(EPICS_BASE_IOC_LIBS)

# Build the IOC application
PROD_IOC = nrpxxsn

# nrpxxsn.dbd will be created and installed
DBD += nrpxxsn.dbd

# nrpxxsn.dbd will include these files:
nrpxxsn_DBD += base.dbd asyn.dbd calc.dbd stream.dbd
nrpxxsn_DBD += initTrace.dbd subroutines.dbd

# nrpxxsn_registerRecordDeviceDriver.cpp derives from nrpxxsn.dbd
nrpxxsn_SRCS += initTrace.c subroutines.c
nrpxxsn_SRCS += nrpxxsn_registerRecordDeviceDriver.cpp

# Build the main IOC entry point where needed
nrpxxsn_SRCS_DEFAULT += nrpxxsnMain.cpp
nrpxxsn_SRCS_vxWorks += -nil-

# Link in the code from our support library
#nrpxxsn_LIBS += nrpxxsnSupport
nrpxxsn_LIBS += asyn calc stream

# To build SNL programs, SNCSEQ must be defined
# in the <top>/configure/RELEASE file
ifneq ($(SNCSEQ),)
    # Build sncProcess into nrpxxsnSupport
    sncProcess_SNCFLAGS += +r
    nrpxxsn_DBD += sncProcess.dbd
    # A .stt sequence program is *not* pre-processed:
    #nrpxxsnSupport_SRCS += sncProcess.stt
    nrpxxsn_SRCS += sncProcess.stt
    #nrpxxsnSupport_LIBS += seq pv
    nrpxxsn_LIBS += seq pv
endif

# Link QSRV (pvAccess Server) if available
ifdef EPICS_QSRV_MAJOR_VERSION
    nrpxxsn_LIBS += qsrv
    nrpxxsn_LIBS += $(EPICS_BASE_PVA_CORE_LIBS)
    nrpxxsn_DBD += PVAServerRegister.dbd
    nrpxxsn_DBD += qsrv.dbd
endif

# Finally link IOC to the EPICS Base libraries
nrpxxsn_LIBS += $(EPICS_BASE_IOC_LIBS)

include $(TOP)/configure/RULES
#----------------------------------------
#  ADD EXTRA GNUMAKE RULES BELOW HERE
