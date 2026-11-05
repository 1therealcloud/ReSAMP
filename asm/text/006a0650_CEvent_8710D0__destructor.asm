.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventVehicleDamage__dtor:near
extern _vmt_CEvent_8710D0:byte
public _CEvent_8710D0__destructor
.text segment byte public use32 'CODE'
_CEvent_8710D0__destructor:
mov dword ptr [ecx], offset _vmt_CEvent_8710D0
jmp near ptr CEventVehicleDamage__dtor
db 090h,090h,090h,090h,090h
.text ends
end
