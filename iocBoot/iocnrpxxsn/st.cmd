#!../../bin/linux-x86_64/nrpxxsn

#- You may have to change nrpxxsn to something else
#- everywhere it appears in this file

< envPaths

cd "${TOP}"

## Register all support components
dbLoadDatabase "dbd/nrpxxsn.dbd"
nrpxxsn_registerRecordDeviceDriver pdbbase

## Load record instances
epicsEnvSet("STREAM_PROTOCOL_PATH", ".:../db")
drvAsynIPPortConfigure ("", ":")
dbLoadRecords "db/nrpxxsn_config.db", "P=", "R="
dbLoadRecords "db/nrpxxsn_measure.db",  "P=", "R="

cd "${TOP}/iocBoot/${IOC}"
iocInit

## Start any sequence programs
#seq sncProcess, "P=", "R="
