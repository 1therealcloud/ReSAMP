.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CAnimGroup__copyAnimGroup:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
public _sub_5BD4C0
.text segment byte public use32 'CODE'
_sub_5BD4C0:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [esp + 8]
imul ecx, ecx, 094h
push eax
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr _CAnimGroup__copyAnimGroup
ret
db 090h,090h,090h,090h,090h
.text ends
end
