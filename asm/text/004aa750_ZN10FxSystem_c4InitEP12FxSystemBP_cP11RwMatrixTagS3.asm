.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
extern _Znaj:near
extern sub_4dcf20:near
public _ZN10FxSystem_c4InitEP12FxSystemBP_cP11RwMatrixTagS3_
public loc_4aa7c7
public loc_4aa7c9
public loc_4aa7d8
public loc_4aa7f2
public loc_4aa81f
.text segment byte public use32 'CODE'
_ZN10FxSystem_c4InitEP12FxSystemBP_cP11RwMatrixTagS3_:
mov eax, dword ptr [esp + 0Ch]
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
mov ebp, ecx
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov dword ptr [ebp + 8], ebx
lea edi, [ebp + 010h]
mov ecx, 010h
rep movsd
mov cl, byte ptr [ebp + 062h]
xor esi, esi
and cl, 0FCh
mov dword ptr [ebp + 0Ch], eax
mov eax, 03E8h
or cl, 4
mov dword ptr [ebp + 054h], esi
mov byte ptr [ebp + 050h], 1
mov byte ptr [ebp + 051h], 0
mov byte ptr [ebp + 052h], 0
mov word ptr [ebp + 05Ch], si
mov word ptr [ebp + 05Eh], ax
mov word ptr [ebp + 060h], ax
mov dword ptr [ebp + 068h], esi
mov dword ptr [ebp + 06Ch], esi
mov dword ptr [ebp + 070h], esi
mov byte ptr [ebp + 062h], cl
mov dword ptr [ebp + 074h], esi
cmp dword ptr [ebx + 020h], esi
je short loc_4aa7d8
push esi
push 014h
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
cmp eax, esi
je short loc_4aa7c7
mov dword ptr [eax + 010h], esi
mov edi, eax
jmp short loc_4aa7c9
loc_4aa7c7:
xor edi, edi
loc_4aa7c9:
mov dword ptr [ebp + 074h], edi
mov esi, dword ptr [ebx + 020h]
mov ecx, 5
rep movsd
xor esi, esi
loc_4aa7d8:
movsx edx, byte ptr [ebx + 01Bh]
shl edx, 2
push edx
call near ptr _Znaj
mov dword ptr [ebp + 078h], eax
mov al, byte ptr [ebx + 01Bh]
add esp, 4
test al, al
jle short loc_4aa81f
loc_4aa7f2:
mov eax, dword ptr [ebx + 01Ch]
mov ecx, dword ptr [eax + esi*4]
mov edx, dword ptr [ecx]
call dword ptr [edx + 0Ch]
mov ecx, dword ptr [ebp + 078h]
mov dword ptr [ecx + esi*4], eax
mov edx, dword ptr [ebp + 078h]
mov ecx, dword ptr [edx + esi*4]
mov edx, dword ptr [ebx + 01Ch]
mov edx, dword ptr [edx + esi*4]
mov eax, dword ptr [ecx]
push ebp
push edx
call dword ptr [eax + 4]
movsx eax, byte ptr [ebx + 01Bh]
inc esi
cmp esi, eax
jl short loc_4aa7f2
loc_4aa81f:
push ebp
lea ecx, [ebp + 07Ch]
call near ptr sub_4dcf20
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
