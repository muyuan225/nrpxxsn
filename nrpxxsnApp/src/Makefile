TOP=../..
include $(TOP)/configure/CONFIG
#----------------------------------------
#  ADD MACRO DEFINITIONS BELOW HERE

# Use typed rset structure (see 3.16.1 release notes)
USR_CPPFLAGS += -DUSE_TYPED_RSET

# Build the IOC application
PROD_IOC = nrpxxsn

# nrpxxsn.dbd will be created and installed
DBD += nrpxxsn.dbd

# nrpxxsn.dbd will include these files:
nrpxxsn_DBD += base.dbd asyn.dbd calc.dbd stream.dbd subroutines.dbd

# nrpxxsn_registerRecordDeviceDriver.cpp derives from nrpxxsn.dbd
nrpxxsn_SRCS += subroutines.c
nrpxxsn_SRCS += nrpxxsn_registerRecordDeviceDriver.cpp

# Build the main IOC entry point where needed
nrpxxsn_SRCS_DEFAULT += nrpxxsnMain.cpp
nrpxxsn_SRCS_vxWorks += -nil-

# Link in the code from our support library
nrpxxsn_LIBS += asyn calc stream

# To build SNL programs, SNCSEQ must be defined
# in the <top>/configure/RELEASE file
ifneq ($(SNCSEQ),)
    sncProcess_SNCFLAGS += +r
    nrpxxsn_DBD += sncProcess.dbd
    # A .stt sequence program is *not* pre-processed:
    nrpxxsn_SRCS += sncProcess.stt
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
