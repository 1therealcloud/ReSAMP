.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr11MallocAlignEjj:near
extern _ZN10CMemoryMgr9FreeAlignEPv:near
public sub_4cf140
public loc_4cf154
.text segment byte public use32 'CODE'
sub_4cf140:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
push edi
je short loc_4cf154
push eax
call near ptr _ZN10CMemoryMgr9FreeAlignEPv
add esp, 4
loc_4cf154:
mov edi, dword ptr [esp + 0Ch]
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
mov dword ptr [esi + 8], edi
pop edi
mov dword ptr [esi + 010h], eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
