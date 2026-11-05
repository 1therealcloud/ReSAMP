.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c7c:byte
extern unk_859a3c:byte
extern unk_874f40:byte
extern unk_874f48:byte
public __rpD3D9VertexDeclarationUnInstV2d
public loc_7555f7
public loc_75560e
public loc_755624
public loc_75565b
public loc_755685
public loc_7556ad
public loc_7556e3
public loc_755717
public loc_75574b
public loc_755788
public loc_7557a9
public loc_7557c3
public loc_7557e4
public loc_7557f4
.text segment byte public use32 'CODE'
__rpD3D9VertexDeclarationUnInstV2d:
mov eax, dword ptr [esp + 4]
sub esp, 8
cmp eax, 0Eh
db 0Fh,087h,0F4h,01h,00h,00h ; ja 0x7557e4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7557f4]
dd offset loc_7557f4
loc_7555f7:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [eax]
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], 0
add esp, 8
ret
loc_75560e:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov eax, dword ptr [eax + 4]
mov dword ptr [ecx + 4], eax
add esp, 8
ret
loc_755624:
mov eax, dword ptr [esp + 014h]
xor ecx, ecx
xor edx, edx
mov cl, byte ptr [eax + 2]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esp + 010h]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [ecx]
mov dl, byte ptr [eax + 1]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [ecx + 4]
add esp, 8
ret
loc_75565b:
mov eax, dword ptr [esp + 014h]
xor ecx, ecx
xor edx, edx
mov cl, byte ptr [eax]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esp + 010h]
fild dword ptr [esp + 014h]
fstp dword ptr [ecx]
mov dl, byte ptr [eax + 1]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fstp dword ptr [ecx + 4]
add esp, 8
ret
loc_755685:
mov eax, dword ptr [esp + 014h]
movsx ecx, word ptr [eax]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esp + 010h]
fild dword ptr [esp + 014h]
fstp dword ptr [ecx]
movsx edx, word ptr [eax + 2]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fstp dword ptr [ecx + 4]
add esp, 8
ret
loc_7556ad:
mov eax, dword ptr [esp + 014h]
xor ecx, ecx
xor edx, edx
mov cl, byte ptr [eax]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esp + 010h]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [ecx]
mov dl, byte ptr [eax + 1]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [ecx + 4]
add esp, 8
ret
loc_7556e3:
mov eax, dword ptr [esp + 014h]
movsx ecx, word ptr [eax]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esp + 010h]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [ecx]
movsx edx, word ptr [eax + 2]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [ecx + 4]
add esp, 8
ret
loc_755717:
mov eax, dword ptr [esp + 014h]
movsx ecx, word ptr [eax]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esp + 010h]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_874f48]
fstp dword ptr [ecx]
movsx edx, word ptr [eax + 2]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_874f48]
fstp dword ptr [ecx + 4]
add esp, 8
ret
loc_75574b:
mov eax, dword ptr [esp + 014h]
mov eax, dword ptr [eax]
mov ecx, eax
and eax, 03FFh
shr ecx, 0Ah
and ecx, 03FFh
xor edx, edx
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 4], edx
db 0DFh,06Ch,024h,00h ; fild qword ptr [esp]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov dword ptr [esp + 4], edx
fstp dword ptr [eax]
db 0DFh,06Ch,024h,00h ; fild qword ptr [esp]
fstp dword ptr [eax + 4]
add esp, 8
ret
loc_755788:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [ecx]
mov ecx, eax
and ecx, 03FFh
test ch, 2
mov dword ptr [esp + 014h], ecx
je short loc_7557a9
or ecx, 0FFFFFC00h
mov dword ptr [esp + 014h], ecx
loc_7557a9:
sar eax, 0Ah
and eax, 03FFh
test ah, 2
mov dword ptr [esp + 0Ch], eax
je short loc_7557c3
or eax, 0FFFFFC00h
mov dword ptr [esp + 0Ch], eax
loc_7557c3:
fild dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
fmul dword ptr ds:[unk_874f40]
fstp dword ptr [eax]
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_874f40]
fstp dword ptr [eax + 4]
add esp, 8
ret
loc_7557e4:
mov eax, dword ptr [esp + 010h]
xor edx, edx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], edx
add esp, 8
ret
nop
loc_7557f4:
dd offset loc_7555f7
dd offset loc_75560e
dd offset loc_75560e
dd offset loc_75560e
dd offset loc_755624
dd offset loc_75565b
dd offset loc_755685
dd offset loc_755685
dd offset loc_7556ad
dd offset loc_7556e3
dd offset loc_7556e3
dd offset loc_755717
dd offset loc_755717
dd offset loc_75574b
dd offset loc_755788
.text ends
end
