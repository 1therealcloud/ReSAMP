.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?createNextSubTask@CTaskComplexBeStill@@UAEPAVCTask@@PAVCPed@@@Z
public loc_62f8ec
public loc_62f8fd
.text segment byte public use32 'CODE'
?createNextSubTask@CTaskComplexBeStill@@UAEPAVCTask@@PAVCPed@@@Z:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0CBh
je short loc_62f8ec
cmp eax, 02C5h
jne short loc_62f8fd
loc_62f8ec:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 024h]
pop edi
pop esi
ret 4
loc_62f8fd:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
