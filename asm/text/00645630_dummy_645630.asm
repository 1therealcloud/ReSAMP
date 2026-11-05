.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
public dummy_645630
.text segment byte public use32 'CODE'
dummy_645630:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
imul eax, eax, 094h
add eax, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
mov edx, dword ptr [eax + ecx*4 + 020h]
push esi
mov esi, dword ptr [esp + 010h]
mov dword ptr [esi], edx
mov eax, dword ptr [eax + ecx*4 + 030h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [ecx], eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
