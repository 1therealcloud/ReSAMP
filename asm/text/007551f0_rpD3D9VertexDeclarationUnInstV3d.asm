.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c7c:byte
extern unk_859a3c:byte
extern unk_874f40:byte
extern unk_874f48:byte
public __rpD3D9VertexDeclarationUnInstV3d
public loc_755208
public loc_755221
public loc_75523f
public loc_75525c
public loc_7552a9
public loc_7552e4
public loc_755314
public loc_75534c
public loc_755399
public loc_7553d5
public loc_75541f
public loc_75545b
public loc_7554a5
public loc_7554fd
public loc_75551e
public loc_75553c
public loc_755556
public loc_755585
public loc_755598
.text segment byte public use32 'CODE'
__rpD3D9VertexDeclarationUnInstV3d:
mov eax, dword ptr [esp + 4]
sub esp, 8
cmp eax, 0Eh
push esi
db 0Fh,087h,084h,03h,00h,00h ; ja 0x755585
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x755598]
dd offset loc_755598
loc_755208:
mov eax, dword ptr [esp + 018h]
xor esi, esi
mov ecx, dword ptr [eax]
mov eax, dword ptr [esp + 014h]
mov dword ptr [eax + 4], esi
mov dword ptr [eax + 8], esi
mov dword ptr [eax], ecx
pop esi
add esp, 8
ret
loc_755221:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 014h]
pop esi
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov ecx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], 0
add esp, 8
ret
loc_75523f:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 014h]
pop esi
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
add esp, 8
ret
loc_75525c:
mov eax, dword ptr [esp + 018h]
xor ecx, ecx
xor edx, edx
pop esi
mov cl, byte ptr [eax + 2]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esp + 010h]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [ecx]
mov dl, byte ptr [eax + 1]
mov dword ptr [esp + 010h], edx
xor edx, edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [ecx + 4]
mov dl, byte ptr [eax]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [ecx + 8]
add esp, 8
ret
loc_7552a9:
mov eax, dword ptr [esp + 018h]
xor ecx, ecx
xor edx, edx
pop esi
mov cl, byte ptr [eax]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esp + 010h]
fild dword ptr [esp + 014h]
fstp dword ptr [ecx]
mov dl, byte ptr [eax + 1]
mov dword ptr [esp + 010h], edx
xor edx, edx
fild dword ptr [esp + 010h]
fstp dword ptr [ecx + 4]
mov dl, byte ptr [eax + 2]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fstp dword ptr [ecx + 8]
add esp, 8
ret
loc_7552e4:
mov ecx, dword ptr [esp + 018h]
pop esi
movsx eax, word ptr [ecx]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 010h]
fild dword ptr [esp + 014h]
fstp dword ptr [eax]
movsx ecx, word ptr [ecx + 2]
mov dword ptr [esp + 010h], ecx
mov dword ptr [eax + 8], 0
fild dword ptr [esp + 010h]
fstp dword ptr [eax + 4]
add esp, 8
ret
loc_755314:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 014h]
pop esi
movsx edx, word ptr [eax]
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fstp dword ptr [ecx]
movsx edx, word ptr [eax + 2]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fstp dword ptr [ecx + 4]
movsx eax, word ptr [eax + 4]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fstp dword ptr [ecx + 8]
add esp, 8
ret
loc_75534c:
mov eax, dword ptr [esp + 018h]
xor ecx, ecx
xor edx, edx
pop esi
mov cl, byte ptr [eax]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esp + 010h]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [ecx]
mov dl, byte ptr [eax + 1]
mov dword ptr [esp + 010h], edx
xor edx, edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [ecx + 4]
mov dl, byte ptr [eax + 2]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [ecx + 8]
add esp, 8
ret
loc_755399:
mov ecx, dword ptr [esp + 018h]
pop esi
movsx eax, word ptr [ecx]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 010h]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [eax]
movsx ecx, word ptr [ecx + 2]
mov dword ptr [esp + 010h], ecx
mov dword ptr [eax + 8], 0
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [eax + 4]
add esp, 8
ret
loc_7553d5:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 014h]
pop esi
movsx edx, word ptr [eax]
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [ecx]
movsx edx, word ptr [eax + 2]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [ecx + 4]
movsx eax, word ptr [eax + 4]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [ecx + 8]
add esp, 8
ret
loc_75541f:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 014h]
pop esi
movsx edx, word ptr [ecx]
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_874f48]
fstp dword ptr [eax]
movsx ecx, word ptr [ecx + 2]
mov dword ptr [esp + 010h], ecx
mov dword ptr [eax + 8], 0
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_874f48]
fstp dword ptr [eax + 4]
add esp, 8
ret
loc_75545b:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 014h]
pop esi
movsx edx, word ptr [eax]
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_874f48]
fstp dword ptr [ecx]
movsx edx, word ptr [eax + 2]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_874f48]
fstp dword ptr [ecx + 4]
movsx eax, word ptr [eax + 4]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_874f48]
fstp dword ptr [ecx + 8]
add esp, 8
ret
loc_7554a5:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [ecx]
mov ecx, eax
mov edx, eax
shr ecx, 0Ah
shr edx, 014h
and ecx, 03FFh
and edx, 03FFh
and eax, 03FFh
xor esi, esi
mov dword ptr [esp + 4], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 8], esi
fild qword ptr [esp + 4]
mov dword ptr [esp + 4], ecx
mov dword ptr [esp + 8], esi
fstp dword ptr [eax]
fild qword ptr [esp + 4]
mov dword ptr [esp + 4], edx
mov dword ptr [esp + 8], esi
pop esi
fstp dword ptr [eax + 4]
db 0DFh,06Ch,024h,00h ; fild qword ptr [esp]
fstp dword ptr [eax + 8]
add esp, 8
ret
loc_7554fd:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [edx]
mov ecx, eax
and ecx, 03FFh
test ch, 2
mov dword ptr [esp + 018h], ecx
je short loc_75551e
or ecx, 0FFFFFC00h
mov dword ptr [esp + 018h], ecx
loc_75551e:
mov ecx, eax
sar ecx, 0Ah
and ecx, 03FFh
test ch, 2
mov dword ptr [esp + 010h], ecx
je short loc_75553c
or ecx, 0FFFFFC00h
mov dword ptr [esp + 010h], ecx
loc_75553c:
sar eax, 014h
and eax, 03FFh
test ah, 2
mov dword ptr [esp + 4], eax
je short loc_755556
or eax, 0FFFFFC00h
mov dword ptr [esp + 4], eax
loc_755556:
fild dword ptr [esp + 018h]
mov eax, dword ptr [esp + 014h]
pop esi
fmul dword ptr ds:[unk_874f40]
fstp dword ptr [eax]
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_874f40]
fstp dword ptr [eax + 4]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_874f40]
fstp dword ptr [eax + 8]
add esp, 8
ret
loc_755585:
mov eax, dword ptr [esp + 014h]
xor esi, esi
mov dword ptr [eax], esi
mov dword ptr [eax + 4], esi
mov dword ptr [eax + 8], esi
pop esi
add esp, 8
ret
loc_755598:
dd offset loc_755208
dd offset loc_755221
dd offset loc_75523f
dd offset loc_75523f
dd offset loc_75525c
dd offset loc_7552a9
dd offset loc_7552e4
dd offset loc_755314
dd offset loc_75534c
dd offset loc_755399
dd offset loc_7553d5
dd offset loc_75541f
dd offset loc_75545b
dd offset loc_7554a5
dd offset loc_7554fd
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
