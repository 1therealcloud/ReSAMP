.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPathNode__GetCoors:near
extern unk_859a9c:byte
public sub_4509a0
public loc_450a4b
.text segment byte public use32 'CODE'
sub_4509a0:
mov eax, dword ptr [esp + 8]
sub esp, 0Ch
xor edx, edx
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je near ptr loc_450a4b
movzx eax, ax
mov eax, dword ptr [ecx + eax*4 + 0804h]
cmp eax, edx
je near ptr loc_450a4b
push esi
mov esi, dword ptr [esp + 018h]
shr esi, 010h
imul esi, esi, 01Ch
lea ecx, [esp + 4]
add esi, eax
push ecx
mov ecx, esi
call near ptr CPathNode__GetCoors
movsx eax, word ptr [esp + 01Ch]
movzx ecx, byte ptr [esi + 016h]
mov edx, eax
and edx, 0Fh
sub edx, 7
imul edx, ecx
sar eax, 4
mov dword ptr [esp + 01Ch], edx
and eax, 0Fh
sub eax, 7
fild dword ptr [esp + 01Ch]
imul eax, ecx
fmul dword ptr ds:[unk_859a9c]
fadd dword ptr [esp + 4]
fstp dword ptr [esp + 4]
mov edx, dword ptr [esp + 4]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [esp + 014h]
mov ecx, eax
fild dword ptr [esp + 01Ch]
mov dword ptr [ecx], edx
pop esi
fmul dword ptr ds:[unk_859a9c]
fadd dword ptr [esp + 4]
fstp dword ptr [esp + 4]
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 8], edx
add esp, 0Ch
ret 0Ch
loc_450a4b:
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax], edx
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], edx
add esp, 0Ch
ret 0Ch
db 090h,090h,090h
.text ends
end
