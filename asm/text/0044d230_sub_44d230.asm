.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_96f854:byte
extern unk_96fa94:byte
public sub_44d230
public loc_44d26f
public loc_44d27a
public loc_44d282
public loc_44d289
.text segment byte public use32 'CODE'
sub_44d230:
mov eax, dword ptr [esp + 4]
movzx ecx, word ptr [esp + 4]
shr eax, 010h
imul eax, eax, 01Ch
shl ecx, 2
add eax, dword ptr [ecx + unk_96f854]
xor edx, edx
mov dl, byte ptr [eax + 018h]
push esi
xor esi, esi
push edi
and edx, 0Fh
jle short loc_44d282
movsx eax, word ptr [eax + 010h]
mov ecx, dword ptr [ecx + unk_96fa94]
lea eax, [ecx + eax*4]
mov ecx, dword ptr [esp + 010h]
mov edi, ecx
shr edi, 010h
lea esp, [esp]
loc_44d26f:
cmp word ptr [eax], cx
jne short loc_44d27a
cmp word ptr [eax + 2], di
je short loc_44d289
loc_44d27a:
inc esi
add eax, 4
cmp esi, edx
jl short loc_44d26f
loc_44d282:
pop edi
xor al, al
pop esi
ret 8
loc_44d289:
pop edi
mov al, 1
pop esi
ret 8
db 087h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
