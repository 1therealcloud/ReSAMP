.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed7IsAliveEv:near
public _ZNK19CEventVehicleThreat10AffectsPedEP4CPed
.text segment byte public use32 'CODE'
_ZNK19CEventVehicleThreat10AffectsPedEP4CPed:
mov ecx, dword ptr [esp + 4]
call near ptr _ZNK4CPed7IsAliveEv
test al, al
setne al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
