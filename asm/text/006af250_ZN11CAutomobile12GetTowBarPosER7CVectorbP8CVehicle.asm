.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZmlRK7CMatrixRK7CVector:near
extern fOne:byte
extern unk_858b8c:byte
extern unk_87109c:byte
extern unk_8710a0:byte
extern unk_8710a8:byte
extern unk_8710ac:byte
extern unk_8d313c:byte
public _ZN11CAutomobile12GetTowBarPosER7CVectorbP8CVehicle
public loc_6af29a
public loc_6af2b2
public loc_6af2cc
public loc_6af300
public loc_6af33b
public loc_6af36a
public loc_6af370
public loc_6af3be
public loc_6af3f2
public loc_6af409
.text segment byte public use32 'CODE'
_ZN11CAutomobile12GetTowBarPosER7CVectorbP8CVehicle:
mov ax, word ptr [ecx + 022h]
sub esp, 0Ch
cmp ax, 020Dh
push esi
je near ptr loc_6af33b
cmp ax, 0213h
je near ptr loc_6af33b
cmp ax, 0202h
je short loc_6af2cc
cmp ax, 0203h
je short loc_6af2cc
cmp ax, 0193h
je short loc_6af2cc
cmp ax, 024Fh
je short loc_6af2cc
cmp ax, 0228h
mov edx, dword ptr [esp + 01Ch]
jne short loc_6af29a
test edx, edx
je short loc_6af29a
cmp word ptr [edx + 022h], 0263h
je short loc_6af2cc
loc_6af29a:
cmp ax, 01E5h
je short loc_6af2b2
cmp ax, 0247h
je short loc_6af2b2
cmp ax, 025Eh
je short loc_6af2b2
cmp ax, 025Fh
jne short loc_6af300
loc_6af2b2:
test edx, edx
je short loc_6af300
mov ax, word ptr [edx + 022h]
cmp ax, 025Eh
je short loc_6af2cc
cmp ax, 025Fh
je short loc_6af2cc
cmp ax, 0260h
jne short loc_6af300
loc_6af2cc:
mov eax, dword ptr [ecx + 0698h]
test eax, eax
je short loc_6af300
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov edx, dword ptr [eax + 030h]
mov ecx, dword ptr [esp + 018h]
add esp, 4
add eax, 030h
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov al, 1
pop esi
add esp, 0Ch
ret 0Ch
loc_6af300:
mov al, byte ptr [esp + 018h]
test al, al
je near ptr loc_6af409
mov esi, dword ptr [esp + 014h]
fld dword ptr ds:[unk_87109c]
mov dword ptr [esi], 0
movsx edx, word ptr [ecx + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 014h]
fadd dword ptr [edx + 4]
fstp dword ptr [esi + 4]
fld dword ptr ds:[unk_858b8c]
jmp near ptr loc_6af3be
loc_6af33b:
fld dword ptr ds:[unk_8710a0]
cmp ax, 0213h
mov eax, dword ptr [esp + 01Ch]
jne near ptr loc_6af3f2
test eax, eax
fstp st(0)
je short loc_6af36a
cmp dword ptr [eax + 0594h], 0Bh
jne short loc_6af36a
cmp word ptr [eax + 022h], 0262h
jne near ptr loc_6af409
loc_6af36a:
fld dword ptr ds:[unk_8710a8]
loc_6af370:
mov esi, dword ptr [esp + 014h]
mov dword ptr [esi], 0
movsx edx, word ptr [ecx + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 014h]
fadd dword ptr [edx + 4]
fstp dword ptr [esi + 4]
movzx eax, word ptr [ecx + 086Ch]
movzx edx, word ptr ds:[unk_8d313c]
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], edx
fidiv dword ptr [esp + 018h]
fsubr dword ptr ds:[fOne]
fmul dword ptr ds:[unk_8710ac]
fadd dword ptr ds:[unk_858b8c]
loc_6af3be:
fsub dword ptr [ecx + 0898h]
push esi
lea eax, [esp + 8]
fstp dword ptr [esi + 8]
mov ecx, dword ptr [ecx + 014h]
push ecx
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esi], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esi + 4], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [esi + 8], eax
mov al, 1
pop esi
add esp, 0Ch
ret 0Ch
loc_6af3f2:
test eax, eax
je near ptr loc_6af370
cmp dword ptr [eax + 0594h], 0Bh
jne near ptr loc_6af370
fstp st(0)
loc_6af409:
xor al, al
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
