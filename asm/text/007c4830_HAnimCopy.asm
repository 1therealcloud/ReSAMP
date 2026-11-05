.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpHAnimHierarchyCreate:near
extern unk_c9b8c8:byte
public _HAnimCopy
public loc_7c487b
public loc_7c48be
public loc_7c48c4
.text segment byte public use32 'CODE'
_HAnimCopy:
mov ecx, dword ptr ds:[unk_c9b8c8]
mov eax, dword ptr [esp + 8]
push ebx
mov ebx, dword ptr [esp + 8]
push esi
add eax, ecx
push edi
lea edi, [ecx + ebx*1]
mov ecx, dword ptr [eax]
mov dword ptr [edi], ecx
mov esi, dword ptr [eax + 4]
test esi, esi
je short loc_7c48c4
mov eax, dword ptr [esi]
test al, 1
jne short loc_7c48c4
mov edx, dword ptr [esi + 020h]
mov ecx, dword ptr [edx + 020h]
mov edx, dword ptr [esi + 4]
push ecx
push eax
push 0
push 0
push edx
call near ptr _RpHAnimHierarchyCreate
mov ecx, dword ptr [eax + 4]
add esp, 014h
xor edx, edx
test ecx, ecx
jle short loc_7c48be
push ebp
xor ecx, ecx
loc_7c487b:
mov ebx, dword ptr [eax + 010h]
inc edx
mov dword ptr [ebx + ecx*1 + 0Ch], 0
mov ebx, dword ptr [esi + 010h]
mov ebp, dword ptr [eax + 010h]
mov ebx, dword ptr [ecx + ebx*1 + 8]
mov dword ptr [ecx + ebp*1 + 8], ebx
mov ebx, dword ptr [esi + 010h]
mov ebp, dword ptr [eax + 010h]
mov ebx, dword ptr [ecx + ebx*1 + 4]
mov dword ptr [ecx + ebp*1 + 4], ebx
mov ebx, dword ptr [esi + 010h]
mov ebp, dword ptr [eax + 010h]
mov ebx, dword ptr [ecx + ebx*1]
mov dword ptr [ecx + ebp*1], ebx
mov ebx, dword ptr [eax + 4]
add ecx, 010h
cmp edx, ebx
jl short loc_7c487b
mov ebx, dword ptr [esp + 014h]
pop ebp
loc_7c48be:
mov dword ptr [edi + 4], eax
mov dword ptr [eax + 014h], ebx
loc_7c48c4:
pop edi
mov eax, ebx
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
