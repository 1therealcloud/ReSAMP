.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern nullsub_89:near
extern sub_4d41c0:near
public _sub_4CF8A0
public loc_4cf8c0
public loc_4cf8d7
.text segment byte public use32 'CODE'
_sub_4CF8A0:
push esi
mov esi, ecx
push edi
push esi
call near ptr sub_4d41c0
xor edi, edi
add esp, 4
cmp word ptr [esi + 8], di
jle short loc_4cf8d7
push ebx
xor ebx, ebx
jmp short loc_4cf8c0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4cf8c0:
mov ecx, dword ptr [esi + 4]
add ecx, ebx
call near ptr nullsub_89
movsx eax, word ptr [esi + 8]
inc edi
add ebx, 0Ch
cmp edi, eax
jl short loc_4cf8c0
pop ebx
loc_4cf8d7:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
