.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__ComputeTargetDoorToExit:near
public dummy_63BAB0
public loc_63bace
.text segment byte public use32 'CODE'
dummy_63BAB0:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_63bace
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esi + 0Ch]
push eax
push ecx
call near ptr CCarEnterExit__ComputeTargetDoorToExit
add esp, 8
mov dword ptr [esi + 010h], eax
loc_63bace:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
