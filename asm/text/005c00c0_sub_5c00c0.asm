.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern __ftol2:near
extern g_currFurnitureId:byte
extern g_furnitureStore:byte
extern unk_858b38:byte
extern unk_858b8c:byte
public sub_5c00c0
public loc_5c0154
public loc_5c018c
public loc_5c01b4
public loc_5c01dd
public loc_5c021a
.text segment byte public use32 'CODE'
sub_5c00c0:
sub esp, 018h
push edi
mov edi, ecx
mov cx, word ptr ds:[g_currFurnitureId]
cmp cx, 0100h
jae near ptr loc_5c021a
movzx eax, cx
inc cx
push esi
lea esi, [eax + eax*4]
mov ax, word ptr [esp + 024h]
mov word ptr ds:[g_currFurnitureId], cx
mov cx, word ptr [esp + 028h]
lea esi, [esi*4 + g_furnitureStore]
mov word ptr [esi + 8], ax
mov word ptr [esi + 0Ah], cx
mov cl, byte ptr [edi + 01Ah]
test cl, cl
je short loc_5c0154
movzx edx, ax
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
mov ecx, eax
mov edx, dword ptr [ecx]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 018h], edx
add eax, 0Ch
mov edx, dword ptr [eax]
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [eax + 4]
fld dword ptr [esp + 8]
fsub dword ptr [esp + 014h]
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], ecx
mov dword ptr [esp + 010h], edx
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 018h]
jmp short loc_5c018c
loc_5c0154:
movzx eax, ax
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
add eax, 0Ch
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [eax + 8]
fld dword ptr [esp + 014h]
mov dword ptr [esp + 018h], ecx
fadd dword ptr ds:[unk_858b8c]
mov dword ptr [esp + 01Ch], edx
fld dword ptr [esp + 018h]
fadd dword ptr ds:[unk_858b8c]
loc_5c018c:
fstp dword ptr [esp + 024h]
fld st(0)
call near ptr __ftol2
mov ecx, eax
mov dword ptr [esp + 028h], ecx
fild dword ptr [esp + 028h]
fsubr st(0), st(1)
fcomp dword ptr ds:[unk_858b38]
fnstsw ax
fstp st(0)
test ah, 5
jnp short loc_5c01b4
inc cl
loc_5c01b4:
fld dword ptr [esp + 024h]
mov byte ptr [esi + 0Ch], cl
call near ptr __ftol2
mov ecx, eax
mov dword ptr [esp + 028h], ecx
fild dword ptr [esp + 028h]
fsubr dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858b38]
fnstsw ax
test ah, 5
jnp short loc_5c01dd
inc cl
loc_5c01dd:
mov al, byte ptr [esp + 02Ch]
mov dl, byte ptr [esp + 034h]
mov byte ptr [esi + 0Dh], cl
mov cl, byte ptr [esp + 030h]
mov byte ptr [esi + 0Fh], cl
mov byte ptr [esi + 0Eh], al
mov byte ptr [esi + 013h], dl
mov al, byte ptr [edi + 018h]
mov byte ptr [esi + 010h], al
mov cl, byte ptr [edi + 019h]
mov byte ptr [esi + 011h], cl
mov dl, byte ptr [edi + 01Ah]
push esi
lea ecx, [edi + 0Ch]
mov byte ptr [esi + 012h], dl
call near ptr _ZN6List_c7AddItemEP10ListItem_c
pop esi
mov al, 1
pop edi
add esp, 018h
ret 014h
loc_5c021a:
xor al, al
pop edi
add esp, 018h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
