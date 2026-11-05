.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CReplay32InitialisePedPoolConversionTableEv:near
extern _ZN7CReplay36InitialiseVehiclePoolConversionTableEv:near
public _ZN7CReplay30InitialisePoolConversionTablesEv
.text segment byte public use32 'CODE'
_ZN7CReplay30InitialisePoolConversionTablesEv:
call near ptr _ZN7CReplay32InitialisePedPoolConversionTableEv
jmp near ptr _ZN7CReplay36InitialiseVehiclePoolConversionTableEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
