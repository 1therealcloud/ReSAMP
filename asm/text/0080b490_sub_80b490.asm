.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_885008:byte
extern unk_88500c:byte
extern unk_885010:byte
public sub_80b490
public loc_80b5a2
public loc_80b5b0
public loc_80b5be
public loc_80b5cc
.text segment byte public use32 'CODE'
sub_80b490:
sub esp, 028h
mov eax, dword ptr [esp + 030h]
fld dword ptr ds:[fOne]
fdiv dword ptr [eax]
fld dword ptr [eax + 4]
fmul st(0), st(1)
fld dword ptr [eax + 8]
fmul st(0), st(2)
fstp dword ptr [esp + 01Ch]
fld dword ptr [eax + 0Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 020h]
fld dword ptr [eax + 010h]
fmul st(0), st(2)
fstp dword ptr [esp + 024h]
fmul dword ptr ds:[unk_885010]
fstp st(1)
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_88500c]
fstp dword ptr [esp + 020h]
fmul dword ptr ds:[unk_885008]
fstp dword ptr [esp + 4]
fnstcw word ptr [esp + 2]
fld dword ptr [esp + 4]
mov ax, word ptr [esp + 2]
or ah, 0Ch
mov word ptr [esp + 030h], ax
fldcw word ptr [esp + 030h]
fistp dword ptr [esp + 8]
fldcw word ptr [esp + 2]
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_885008]
fstp dword ptr [esp + 4]
fnstcw word ptr [esp + 2]
fld dword ptr [esp + 4]
mov ax, word ptr [esp + 2]
or ah, 0Ch
mov word ptr [esp + 030h], ax
fldcw word ptr [esp + 030h]
fistp dword ptr [esp + 0Ch]
fldcw word ptr [esp + 2]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_885008]
fstp dword ptr [esp + 4]
fnstcw word ptr [esp + 2]
fld dword ptr [esp + 4]
mov ax, word ptr [esp + 2]
or ah, 0Ch
mov word ptr [esp + 030h], ax
fldcw word ptr [esp + 030h]
fistp dword ptr [esp + 010h]
fldcw word ptr [esp + 2]
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_885008]
fstp dword ptr [esp + 4]
fnstcw word ptr [esp + 2]
fld dword ptr [esp + 4]
mov ax, word ptr [esp + 2]
or ah, 0Ch
mov word ptr [esp + 030h], ax
fldcw word ptr [esp + 030h]
fistp dword ptr [esp + 014h]
fldcw word ptr [esp + 2]
mov eax, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 8]
mov edx, 0FFh
cmp ecx, edx
mov byte ptr [eax], dl
jge short loc_80b5a2
mov byte ptr [eax], cl
loc_80b5a2:
mov ecx, dword ptr [esp + 0Ch]
mov byte ptr [eax + 1], dl
cmp ecx, edx
jge short loc_80b5b0
mov byte ptr [eax + 1], cl
loc_80b5b0:
mov ecx, dword ptr [esp + 010h]
mov byte ptr [eax + 2], dl
cmp ecx, edx
jge short loc_80b5be
mov byte ptr [eax + 2], cl
loc_80b5be:
mov ecx, dword ptr [esp + 014h]
mov byte ptr [eax + 3], dl
cmp ecx, edx
jge short loc_80b5cc
mov byte ptr [eax + 3], cl
loc_80b5cc:
add esp, 028h
ret
.text ends
end
