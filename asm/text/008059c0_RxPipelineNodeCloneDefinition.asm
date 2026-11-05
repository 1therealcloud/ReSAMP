.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __NodeClone:near
public _RxPipelineNodeCloneDefinition
public loc_8059e5
public loc_8059ff
public loc_805a04
public loc_805a0e
.text segment byte public use32 'CODE'
_RxPipelineNodeCloneDefinition:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
xor eax, eax
test edi, edi
je short loc_805a0e
mov ebx, dword ptr [esp + 014h]
test ebx, ebx
je short loc_805a04
mov ecx, dword ptr [edi]
xor edx, edx
add ecx, 020h
mov esi, dword ptr [ecx]
test esi, esi
jbe short loc_805a04
mov ecx, dword ptr [ecx + 4]
loc_8059e5:
cmp dword ptr [ecx], ebx
je short loc_8059ff
inc edx
add ecx, 0Ch
cmp edx, esi
jb short loc_8059e5
push ebx
push edi
call near ptr __NodeClone
add esp, 8
pop edi
pop esi
pop ebx
ret
loc_8059ff:
cmp edx, -1
jne short loc_805a0e
loc_805a04:
push ebx
push edi
call near ptr __NodeClone
add esp, 8
loc_805a0e:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
