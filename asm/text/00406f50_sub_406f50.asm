.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c0ec78:byte
extern unk_c0ed38:byte
public sub_406f50
public loc_406f71
public loc_406f80
public loc_406f85
.text segment byte public use32 'CODE'
sub_406f50:
mov ecx, dword ptr [esp + 4]
movsx edx, word ptr [ecx*2 + unk_c0ec78]
push esi
xor eax, eax
test edx, edx
push edi
jle short loc_406f80
mov esi, dword ptr [esp + 010h]
imul ecx, ecx, 02Eh
add ecx, offset unk_c0ed38
loc_406f71:
movzx edi, word ptr [ecx]
cmp edi, esi
je short loc_406f85
inc eax
add ecx, 2
cmp eax, edx
jl short loc_406f71
loc_406f80:
pop edi
xor al, al
pop esi
ret
loc_406f85:
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
