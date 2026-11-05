.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4d1190:near
public sub_4cf4e0
public loc_4cf4f0
public loc_4cf507
.text segment byte public use32 'CODE'
sub_4cf4e0:
push esi
push edi
mov esi, ecx
xor edi, edi
cmp word ptr [esi + 8], di
jle short loc_4cf507
push ebx
xor ebx, ebx
nop
loc_4cf4f0:
mov ecx, dword ptr [esi + 4]
add ecx, ebx
call near ptr sub_4d1190
movsx eax, word ptr [esi + 8]
inc edi
add ebx, 0Ch
cmp edi, eax
jl short loc_4cf4f0
pop ebx
loc_4cf507:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
