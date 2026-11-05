.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
extern sub_411660:near
public sub_40f590
public loc_40f5b7
public loc_40f5d9
.text segment byte public use32 'CODE'
sub_40f590:
push esi
mov esi, ecx
movsx eax, word ptr [esi + 4]
inc eax
push edi
lea eax, [eax + eax*4]
shl eax, 1
push 0
push eax
call near ptr _ZN10CMemoryMgr6MallocEj
xor edi, edi
add esp, 8
cmp word ptr [esi + 4], di
mov dword ptr [esi + 01Ch], eax
jle short loc_40f5d9
push ebx
xor ebx, ebx
loc_40f5b7:
mov ecx, dword ptr [esi + 018h]
mov eax, dword ptr [esi + 014h]
lea edx, [ecx + edi*8]
mov ecx, dword ptr [esi + 01Ch]
push edx
push eax
add ecx, ebx
call near ptr sub_411660
movsx ecx, word ptr [esi + 4]
inc edi
add ebx, 0Ah
cmp edi, ecx
jl short loc_40f5b7
pop ebx
loc_40f5d9:
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
