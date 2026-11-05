.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859a9c:byte
public sub_44da30
public loc_44da97
public loc_44dace
public loc_44daf3
.text segment byte public use32 'CODE'
sub_44da30:
mov eax, dword ptr [esp + 4]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je near ptr loc_44daf3
movzx eax, ax
mov edx, dword ptr [ecx + eax*4 + 0804h]
test edx, edx
je near ptr loc_44daf3
mov eax, dword ptr [esp + 8]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je near ptr loc_44daf3
movzx eax, ax
mov eax, dword ptr [ecx + eax*4 + 0804h]
test eax, eax
je near ptr loc_44daf3
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
shr ecx, 010h
shr esi, 010h
imul ecx, ecx, 01Ch
imul esi, esi, 01Ch
add ecx, edx
mov dl, byte ptr [esi + eax*1 + 016h]
add esi, eax
mov al, byte ptr [ecx + 016h]
db 03Ah,0C2h ; cmp al, dl
push edi
jae short loc_44da97
mov dl, al
loc_44da97:
movsx eax, word ptr [esp + 014h]
mov edi, eax
and edi, 0Fh
movzx edx, dl
sub edi, 7
imul edi, edx
mov edx, dword ptr [esp + 018h]
mov dword ptr [esp + 014h], edi
pop edi
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a9c]
fadd dword ptr [edx]
fstp dword ptr [edx]
mov dl, byte ptr [esi + 016h]
mov cl, byte ptr [ecx + 016h]
db 03Ah,0CAh ; cmp cl, dl
pop esi
jb short loc_44dace
mov cl, dl
loc_44dace:
sar eax, 4
and eax, 0Fh
movzx ecx, cl
sub eax, 7
imul eax, ecx
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [esp + 014h]
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859a9c]
fadd dword ptr [eax]
fstp dword ptr [eax]
loc_44daf3:
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
