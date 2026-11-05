.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventVehicleDamage__ctor:near
extern _vmt_CEvent_8710D0:byte
public _CEvent_8710D0__constructor
.text segment byte public use32 'CODE'
_CEvent_8710D0__constructor:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 4]
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 0Ch]
push eax
push ecx
push edx
mov ecx, esi
call near ptr CEventVehicleDamage__ctor
mov dword ptr [esi], offset _vmt_CEvent_8710D0
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
