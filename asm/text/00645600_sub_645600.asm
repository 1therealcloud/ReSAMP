.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
extern sub_6e3d10:near
public _sub_645600
.text segment byte public use32 'CODE'
_sub_645600:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 0Ch]
imul ecx, ecx, 094h
push esi
mov esi, dword ptr [esp + 8]
push eax
push esi
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr sub_6e3d10
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
