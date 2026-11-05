.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
extern sub_4d0c90:near
public sub_4cf510
public loc_4cf522
public loc_4cf540
.text segment byte public use32 'CODE'
sub_4cf510:
push ebp
push esi
push edi
mov esi, ecx
xor edi, edi
xor ebp, ebp
cmp word ptr [esi + 8], di
jle short loc_4cf540
push ebx
xor ebx, ebx
loc_4cf522:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esi + 4]
push eax
add ecx, ebx
call near ptr sub_4d0c90
movsx ecx, word ptr [esi + 8]
add ebp, eax
inc edi
add ebx, 0Ch
cmp edi, ecx
jl short loc_4cf522
pop ebx
loc_4cf540:
push 0
push ebp
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
pop edi
pop esi
pop ebp
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
