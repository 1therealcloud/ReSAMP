.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4e0400
public loc_4e043c
.text segment byte public use32 'CODE'
sub_4e0400:
mov al, byte ptr [ecx + 014h]
test al, al
je short loc_4e043c
movsx eax, word ptr [esp + 0Ch]
mov edx, eax
imul edx, edx, 012D4h
push esi
mov esi, dword ptr [ecx]
movsx edx, word ptr [edx + esi*1 + 010h]
movzx esi, word ptr [esp + 8]
cmp edx, esi
pop esi
jne short loc_4e043c
movsx eax, word ptr [ecx + eax*2 + 066Ch]
movzx ecx, word ptr [esp + 8]
cmp eax, ecx
jne short loc_4e043c
mov al, 1
ret 0Ch
loc_4e043c:
xor al, al
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
