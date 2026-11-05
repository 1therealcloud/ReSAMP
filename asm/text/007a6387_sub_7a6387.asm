.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b3d6d:near
public sub_7a6387
public loc_7a63e1
public loc_7a63fa
public loc_7a6433
public loc_7a6436
public loc_7a645d
public loc_7a6492
public loc_7a64a5
public loc_7a64ac
.text segment byte public use32 'CODE'
sub_7a6387:
push ebp
mov ebp, esp
sub esp, 034h
push ebx
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 098h]
mov ecx, dword ptr [eax + 0Ch]
mov esi, dword ptr [eax]
mov ebx, dword ptr [eax + 8]
mov edx, dword ptr [ebx]
mov dword ptr [ebp - 4], ecx
mov ecx, dword ptr [eax + 010h]
and esi, 0FFFFFFh
lea eax, [ebx + esi*4]
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [edi + 014h]
mov edx, dword ptr [eax + edx*4]
mov dword ptr [ebp - 8], edx
mov edx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [edx]
mov dword ptr [ebp - 010h], ecx
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [eax + ecx*4]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [ebp - 8]
mov dword ptr [ebp - 014h], eax
mov eax, dword ptr [ecx]
cmp eax, dword ptr [edx]
jne short loc_7a63e1
mov eax, dword ptr [ecx + 8]
cmp eax, dword ptr [edx + 8]
je short loc_7a63fa
loc_7a63e1:
mov eax, dword ptr [ecx]
mov edx, dword ptr [ebp - 014h]
cmp eax, dword ptr [edx]
jne near ptr loc_7a6492
mov eax, dword ptr [ecx + 8]
cmp eax, dword ptr [edx + 8]
jne near ptr loc_7a6492
loc_7a63fa:
mov eax, dword ptr [edi]
push 0
push 0
push 4
lea ecx, [ebp - 034h]
push ecx
push dword ptr [edi + 094h]
mov ecx, edi
call dword ptr [eax + 06Ch]
xor ecx, ecx
cmp eax, ecx
jl near ptr loc_7a64ac
cmp dword ptr [ebp - 4], ecx
mov dword ptr [ebp - 8], ecx
jbe short loc_7a645d
mov ecx, dword ptr [ebp - 010h]
mov eax, dword ptr [edi + 014h]
lea edx, [ebp - 024h]
sub ecx, edx
mov dword ptr [ebp - 014h], ecx
jmp short loc_7a6436
loc_7a6433:
mov ecx, dword ptr [ebp - 014h]
loc_7a6436:
mov edx, dword ptr [ebp - 8]
shl edx, 2
add ecx, edx
mov ecx, dword ptr [ebp + ecx*1 - 024h]
mov ecx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ecx + 0Ch]
mov ecx, dword ptr [ebp + ecx*4 - 034h]
inc dword ptr [ebp - 8]
mov dword ptr [ebp + edx*1 - 024h], ecx
mov ecx, dword ptr [ebp - 8]
cmp ecx, dword ptr [ebp - 4]
jb short loc_7a6433
xor ecx, ecx
loc_7a645d:
push ecx
push 01000000h
push ecx
push esi
push ecx
push dword ptr [ebp - 0Ch]
lea eax, [ebp - 024h]
push ebx
push dword ptr [ebp - 4]
mov ecx, edi
push eax
push 2
call near ptr sub_7b3d6d
xor eax, eax
push eax
push eax
push eax
push esi
push dword ptr [ebp - 0Ch]
lea eax, [ebp - 024h]
push ebx
push eax
push dword ptr [ebp - 4]
push dword ptr [ebp - 010h]
push 058h
jmp short loc_7a64a5
loc_7a6492:
xor eax, eax
push eax
push eax
push eax
push esi
push eax
push dword ptr [ebp - 0Ch]
push ebx
push dword ptr [ebp - 4]
push dword ptr [ebp - 010h]
push 0Bh
loc_7a64a5:
mov ecx, edi
call near ptr sub_7b3d6d
loc_7a64ac:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
