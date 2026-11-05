.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d2d20
public loc_7d2d5b
public loc_7d2d72
public loc_7d2d7f
.text segment byte public use32 'CODE'
sub_7d2d20:
sub esp, 8
mov eax, dword ptr [esp + 010h]
mov dl, 0Ah
cmp eax, 8
mov ecx, eax
db 0C6h,044h,024h,00h,089h ; mov byte ptr [esp], 0x89
mov byte ptr [esp + 1], 050h
mov byte ptr [esp + 2], 04Eh
mov byte ptr [esp + 3], 047h
mov byte ptr [esp + 4], 0Dh
mov byte ptr [esp + 5], dl
mov byte ptr [esp + 6], 01Ah
mov byte ptr [esp + 7], dl
jbe short loc_7d2d7f
mov ecx, 8
loc_7d2d5b:
push esi
mov esi, dword ptr [esp + 010h]
push edi
lea edi, [esp + 8]
xor eax, eax
repe cmpsb
pop edi
pop esi
je short loc_7d2d72
sbb eax, eax
sbb eax, -1
loc_7d2d72:
xor ecx, ecx
test eax, eax
sete cl
mov eax, ecx
add esp, 8
ret
loc_7d2d7f:
cmp eax, 1
jae short loc_7d2d5b
xor eax, eax
xor ecx, ecx
test eax, eax
sete cl
mov eax, ecx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
