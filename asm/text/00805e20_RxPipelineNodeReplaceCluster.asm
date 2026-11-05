.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __NodeClone:near
public _RxPipelineNodeReplaceCluster
public loc_805e5c
public loc_805e68
public loc_805e8b
.text segment byte public use32 'CODE'
_RxPipelineNodeReplaceCluster:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
test ebp, ebp
push edi
je short loc_805e8b
cmp dword ptr [ebp], 0
je short loc_805e8b
mov edi, dword ptr [esp + 018h]
test edi, edi
je short loc_805e8b
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_805e8b
mov edx, dword ptr [esp + 01Ch]
test edx, edx
je short loc_805e8b
mov ebx, dword ptr [esp + 020h]
test ebx, ebx
je short loc_805e8b
mov eax, dword ptr [ecx + 020h]
xor esi, esi
test eax, eax
jbe short loc_805e68
mov ecx, dword ptr [ecx + 024h]
loc_805e5c:
cmp dword ptr [ecx], edx
je short loc_805e68
inc esi
add ecx, 0Ch
cmp esi, eax
jb short loc_805e5c
loc_805e68:
cmp esi, eax
je short loc_805e8b
push 0
push edi
call near ptr __NodeClone
add esp, 8
test eax, eax
je short loc_805e8b
mov edx, dword ptr [eax + 024h]
lea ecx, [esi + esi*2]
pop edi
mov eax, ebp
pop esi
mov dword ptr [edx + ecx*4], ebx
pop ebp
pop ebx
ret
loc_805e8b:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
