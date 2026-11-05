.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?processPed@CTaskSimpleSetCharIgnoreWeaponRangeFlag@@UAE_NPAVCPed@@@Z
.text segment byte public use32 'CODE'
?processPed@CTaskSimpleSetCharIgnoreWeaponRangeFlag@@UAE_NPAVCPed@@@Z:
movzx ecx, byte ptr [ecx + 8]
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 0478h]
shl ecx, 9
xor ecx, edx
and ecx, 0200h
xor edx, ecx
mov dword ptr [eax + 0478h], edx
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
