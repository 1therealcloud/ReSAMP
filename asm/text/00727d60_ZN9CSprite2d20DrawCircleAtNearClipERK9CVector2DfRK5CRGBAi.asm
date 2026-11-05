.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11NearScreenZE:byte
extern _ZN9CSprite2d13RecipNearClipE:byte
extern __ftol2:near
extern fOne:byte
extern unk_858b8c:byte
extern unk_8595ec:byte
extern unk_859a44:byte
extern unk_85a778:byte
extern unk_bb3e00:byte
extern unk_c8046c:byte
extern unk_c80470:byte
extern unk_c80474:byte
extern unk_c80478:byte
extern unk_c8047c:byte
extern unk_c80480:byte
extern unk_c80484:byte
extern unk_c80488:byte
extern unk_c8048c:byte
extern unk_c80490:byte
extern unk_c80494:byte
extern unk_c80498:byte
extern unk_c8049c:byte
extern unk_c804a0:byte
extern unk_c804a4:byte
extern unk_c804a8:byte
extern unk_c804ac:byte
extern unk_c804b0:byte
extern unk_c804b4:byte
extern unk_c804b8:byte
public _ZN9CSprite2d20DrawCircleAtNearClipERK9CVector2DfRK5CRGBAi
public loc_727e20
public loc_727fc3
.text segment byte public use32 'CODE'
_ZN9CSprite2d20DrawCircleAtNearClipERK9CVector2DfRK5CRGBAi:
push ecx
mov edx, dword ptr ds:[_ZN9CSprite2d11NearScreenZE]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 01Ch]
push edi
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [edi]
mov dword ptr ds:[_ZN9CSprite2d10maVerticesE], eax
mov ecx, dword ptr [edi + 4]
mov eax, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
mov dword ptr ds:[unk_c8046c], ecx
xor ecx, ecx
mov dword ptr ds:[unk_c80474], eax
mov dword ptr ds:[unk_c80470], edx
mov ebx, dword ptr [esp + 024h]
mov dword ptr ds:[unk_c8047c], 03F000000h
mov dword ptr ds:[unk_c80480], 03F000000h
mov ch, byte ptr [esi + 3]
movzx edx, byte ptr [esi + 1]
movzx eax, byte ptr [esi + 2]
mov cl, byte ptr [esi]
push 0
push 1
shl ecx, 8
or ecx, edx
shl ecx, 8
or ecx, eax
mov eax, 0168h
cdq
idiv ebx
mov dword ptr ds:[unk_c80478], ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [edx + 020h]
xor ebp, ebp
add esp, 010h
test ebx, ebx
mov dword ptr [esp + 020h], ebp
jle near ptr loc_727fc3
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8595ec]
fmul dword ptr ds:[unk_85a778]
fstp dword ptr [esp + 010h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_727e20:
fild dword ptr [esp + 020h]
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8595ec]
fmul dword ptr ds:[unk_85a778]
fld dword ptr ds:[unk_859a44]
fadd st(0), st(1)
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
and eax, 0FFh
fmul dword ptr [eax*4 + unk_bb3e00]
lea ebx, [eax*4 + unk_bb3e00]
fadd dword ptr [edi]
fstp dword ptr ds:[unk_c80484]
fld st(0)
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
mov ecx, dword ptr ds:[_ZN9CSprite2d11NearScreenZE]
mov edx, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
and eax, 0FFh
fmul dword ptr [eax*4 + unk_bb3e00]
lea eax, [eax*4 + unk_bb3e00]
fadd dword ptr [edi + 4]
mov dword ptr ds:[unk_c8048c], ecx
xor ecx, ecx
mov dword ptr ds:[unk_c80490], edx
fstp dword ptr ds:[unk_c80488]
mov ch, byte ptr [esi + 3]
fld dword ptr [ebx]
fadd dword ptr ds:[fOne]
movzx edx, byte ptr [esi + 1]
fmul dword ptr ds:[unk_858b8c]
mov cl, byte ptr [esi]
shl ecx, 8
or ecx, edx
movzx edx, byte ptr [esi + 2]
fstp dword ptr ds:[unk_c80498]
fld dword ptr [eax]
shl ecx, 8
fadd dword ptr ds:[fOne]
or ecx, edx
mov dword ptr ds:[unk_c80494], ecx
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr ds:[unk_c8049c]
fadd dword ptr [esp + 010h]
fld dword ptr ds:[unk_859a44]
fadd st(0), st(1)
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
and eax, 0FFh
fmul dword ptr [eax*4 + unk_bb3e00]
lea ebx, [eax*4 + unk_bb3e00]
fadd dword ptr [edi]
fstp dword ptr ds:[unk_c804a0]
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
mov ecx, dword ptr ds:[_ZN9CSprite2d11NearScreenZE]
mov edx, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
and eax, 0FFh
fmul dword ptr [eax*4 + unk_bb3e00]
lea eax, [eax*4 + unk_bb3e00]
fadd dword ptr [edi + 4]
mov dword ptr ds:[unk_c804a8], ecx
xor ecx, ecx
mov dword ptr ds:[unk_c804ac], edx
fstp dword ptr ds:[unk_c804a4]
mov ch, byte ptr [esi + 3]
movzx edx, byte ptr [esi + 1]
mov cl, byte ptr [esi]
shl ecx, 8
or ecx, edx
shl ecx, 8
fld dword ptr [ebx]
movzx edx, byte ptr [esi + 2]
fadd dword ptr ds:[fOne]
push 0
push 1
fmul dword ptr ds:[unk_858b8c]
push 2
or ecx, edx
fstp dword ptr ds:[unk_c804b4]
push 3
fld dword ptr [eax]
mov eax, dword ptr ds:[_RwEngineInstance]
fadd dword ptr ds:[fOne]
push offset _ZN9CSprite2d10maVerticesE
mov dword ptr ds:[unk_c804b0], ecx
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr ds:[unk_c804b8]
call dword ptr [eax + 02Ch]
mov eax, dword ptr [esp + 038h]
add esp, 014h
inc ebp
cmp ebp, eax
mov dword ptr [esp + 020h], ebp
jl near ptr loc_727e20
loc_727fc3:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
