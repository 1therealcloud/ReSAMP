.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c89690:byte
extern unk_c89694:byte
extern unk_c896b8:byte
public sub_739de0
public loc_739e4c
.text segment byte public use32 'CODE'
sub_739de0:
sub esp, 0Ch
mov ecx, dword ptr [esp + 014h]
db 0C7h,044h,024h,00h,00h,00h,00h,00h ; mov dword ptr [esp], 0
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
mov eax, ecx
mov dword ptr [eax], edx
mov dword ptr [esp + 4], 0
mov edx, dword ptr [esp + 4]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 8], 0
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 8], edx
movzx eax, byte ptr [esp + 010h]
imul eax, eax, 02Ch
mov dl, byte ptr [eax + unk_c896b8]
test dl, dl
je short loc_739e4c
cmp dword ptr [eax + unk_c89690], 025h
jne short loc_739e4c
lea eax, [eax + unk_c89694]
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov al, 1
add esp, 0Ch
ret
loc_739e4c:
xor al, al
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
