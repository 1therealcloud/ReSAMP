.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
public dummy_639FC0
.text segment byte public use32 'CODE'
dummy_639FC0:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [esp + 8]
imul ecx, ecx, 094h
push eax
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr _ZN17CVehicleAnimGroup8GetGroupEi
ret
db 090h,090h,090h,090h,090h
.text ends
end
