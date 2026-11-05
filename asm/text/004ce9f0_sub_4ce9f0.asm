.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr11MallocAlignEjj:near
extern sub_4cfb70:near
public sub_4ce9f0
public loc_4cea20
public loc_4cea31
.text segment byte public use32 'CODE'
sub_4ce9f0:
push ebx
push edi
mov edi, dword ptr [esp + 0Ch]
mov ebx, ecx
lea eax, [edi + edi*2]
lea ecx, [eax*8 - 1]
shr ecx, 6
push 0
inc ecx
shl ecx, 6
push 040h
push ecx
call near ptr _ZN10CMemoryMgr11MallocAlignEjj
add esp, 0Ch
test edi, edi
mov dword ptr [ebx + 010h], eax
jle short loc_4cea31
push esi
xor esi, esi
loc_4cea20:
mov ecx, dword ptr [ebx + 010h]
add ecx, esi
call near ptr sub_4cfb70
add esi, 018h
dec edi
jne short loc_4cea20
pop esi
loc_4cea31:
pop edi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
