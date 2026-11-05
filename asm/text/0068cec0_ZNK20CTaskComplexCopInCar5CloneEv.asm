.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexCopInCarC2EP8CVehicleP4CPedS3_b:near
extern _ZN5CTasknwEj:near
extern _eh_handler_68cec0:near
public _ZNK20CTaskComplexCopInCar5CloneEv
public loc_68cf22
.text segment byte public use32 'CODE'
_ZNK20CTaskComplexCopInCar5CloneEv:
push -1
push offset _eh_handler_68cec0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 034h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_68cf22
mov edx, dword ptr [esi + 014h]
xor ecx, ecx
mov cl, byte ptr [esi + 030h]
and ecx, 0FFFFFF01h
push ecx
mov ecx, dword ptr [esi + 010h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr _ZN20CTaskComplexCopInCarC2EP8CVehicleP4CPedS3_b
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_68cf22:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
