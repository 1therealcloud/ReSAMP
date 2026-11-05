.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_96fa94:byte
public sub_44d310
public loc_44d31f
public loc_44d33f
public loc_44d37a
public loc_44d380
public loc_44d394
public loc_44d39e
.text segment byte public use32 'CODE'
sub_44d310:
push ecx
push ebx
push ebp
push esi
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [esp + 014h]
push edi
lea ecx, [ecx]
loc_44d31f:
xor ebx, ebx
mov bl, byte ptr [ecx + 018h]
xor ebp, ebp
xor edi, edi
and ebx, 0Fh
jle short loc_44d39e
movzx eax, word ptr [ecx + 012h]
movsx edx, word ptr [ecx + 010h]
mov eax, dword ptr [eax*4 + unk_96fa94]
lea esi, [eax + edx*4]
loc_44d33f:
mov eax, dword ptr [esi]
movzx edx, ax
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [eax + edx*4 + 0804h]
test edx, edx
je short loc_44d380
mov eax, dword ptr [esp + 018h]
shr eax, 010h
imul eax, eax, 01Ch
add eax, edx
je short loc_44d380
cmp eax, dword ptr [esp + 01Ch]
je short loc_44d380
mov dl, byte ptr [eax + 01Ah]
shr dl, 4
test dl, dl
jbe short loc_44d37a
cmp dl, 0Ah
jbe short loc_44d380
loc_44d37a:
test ebp, ebp
jne short loc_44d394
mov ebp, eax
loc_44d380:
inc edi
add esi, 4
cmp edi, ebx
jl short loc_44d33f
test ebp, ebp
je short loc_44d39e
mov dword ptr [esp + 01Ch], ecx
mov ecx, ebp
jmp short loc_44d31f
loc_44d394:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
pop ecx
ret 8
loc_44d39e:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
pop ecx
ret 8
db 0FFh,090h,090h,090h,090h,090h,090h,090h
.text ends
end
