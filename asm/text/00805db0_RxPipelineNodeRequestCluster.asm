.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __NodeClone:near
public _RxPipelineNodeRequestCluster
public loc_805de2
public loc_805dee
public loc_805e10
.text segment byte public use32 'CODE'
_RxPipelineNodeRequestCluster:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
test ebx, ebx
push edi
je short loc_805e10
cmp dword ptr [ebx], 0
je short loc_805e10
mov edi, dword ptr [esp + 014h]
test edi, edi
je short loc_805e10
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_805e10
mov esi, dword ptr [esp + 018h]
test esi, esi
je short loc_805e10
mov edx, dword ptr [ecx + 020h]
xor eax, eax
test edx, edx
jbe short loc_805dee
mov ecx, dword ptr [ecx + 024h]
loc_805de2:
cmp dword ptr [ecx], esi
je short loc_805e10
inc eax
add ecx, 0Ch
cmp eax, edx
jb short loc_805de2
loc_805dee:
push esi
push edi
call near ptr __NodeClone
add esp, 8
test eax, eax
je short loc_805e10
mov ecx, dword ptr [eax + 020h]
mov edx, dword ptr [eax + 028h]
pop edi
pop esi
mov eax, ebx
mov dword ptr [edx + ecx*4 - 4], 2
pop ebx
ret
loc_805e10:
pop edi
pop esi
xor eax, eax
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
