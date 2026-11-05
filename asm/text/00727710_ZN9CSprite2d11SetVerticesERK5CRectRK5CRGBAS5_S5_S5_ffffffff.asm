.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CSprite2d10maVerticesE:byte
extern _ZN9CSprite2d11NearScreenZE:byte
extern _ZN9CSprite2d13RecipNearClipE:byte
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
extern unk_c804bc:byte
extern unk_c804c0:byte
extern unk_c804c4:byte
extern unk_c804c8:byte
extern unk_c804cc:byte
extern unk_c804d0:byte
extern unk_c804d4:byte
public _ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_ffffffff
.text segment byte public use32 'CODE'
_ZN9CSprite2d11SetVerticesERK5CRectRK5CRGBAS5_S5_S5_ffffffff:
mov eax, dword ptr [esp + 4]
fld dword ptr ds:[_ZN9CSprite2d11NearScreenZE]
mov ecx, dword ptr [eax]
mov dword ptr ds:[_ZN9CSprite2d10maVerticesE], ecx
mov edx, dword ptr [eax + 0Ch]
fst dword ptr ds:[unk_c80470]
mov dword ptr ds:[unk_c8046c], edx
mov ecx, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
mov edx, dword ptr [esp + 018h]
mov dword ptr ds:[unk_c8047c], edx
mov dword ptr ds:[unk_c80474], ecx
mov ecx, dword ptr [esp + 01Ch]
xor edx, edx
mov dword ptr ds:[unk_c80480], ecx
mov ecx, dword ptr [esp + 010h]
mov dh, byte ptr [ecx + 3]
push esi
movzx esi, byte ptr [ecx + 1]
mov dl, byte ptr [ecx]
movzx ecx, byte ptr [ecx + 2]
shl edx, 8
or edx, esi
shl edx, 8
or edx, ecx
mov dword ptr ds:[unk_c80478], edx
mov edx, dword ptr [eax + 8]
mov dword ptr ds:[unk_c80484], edx
mov ecx, dword ptr [eax + 0Ch]
fst dword ptr ds:[unk_c8048c]
mov edx, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
mov dword ptr ds:[unk_c80490], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr ds:[unk_c8049c], edx
mov dword ptr ds:[unk_c80488], ecx
mov ecx, dword ptr [esp + 024h]
xor edx, edx
mov dword ptr ds:[unk_c80498], ecx
mov ecx, dword ptr [esp + 018h]
mov dh, byte ptr [ecx + 3]
movzx esi, byte ptr [ecx + 1]
mov dl, byte ptr [ecx]
movzx ecx, byte ptr [ecx + 2]
shl edx, 8
or edx, esi
shl edx, 8
or edx, ecx
mov dword ptr ds:[unk_c80494], edx
mov edx, dword ptr [eax + 8]
mov dword ptr ds:[unk_c804a0], edx
mov ecx, dword ptr [eax + 4]
fst dword ptr ds:[unk_c804a8]
mov edx, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
mov dword ptr ds:[unk_c804ac], edx
mov edx, dword ptr [esp + 038h]
mov dword ptr ds:[unk_c804a4], ecx
mov ecx, dword ptr [esp + 034h]
mov dword ptr ds:[unk_c804b8], edx
mov dword ptr ds:[unk_c804b4], ecx
mov ecx, dword ptr [esp + 010h]
movzx esi, byte ptr [ecx + 1]
xor edx, edx
mov dh, byte ptr [ecx + 3]
mov dl, byte ptr [ecx]
movzx ecx, byte ptr [ecx + 2]
shl edx, 8
or edx, esi
shl edx, 8
or edx, ecx
mov ecx, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
mov dword ptr ds:[unk_c804b0], edx
mov edx, dword ptr [eax]
mov dword ptr ds:[unk_c804bc], edx
mov eax, dword ptr [eax + 4]
fstp dword ptr ds:[unk_c804c4]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr ds:[unk_c804c0], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr ds:[unk_c804c8], ecx
mov dword ptr ds:[unk_c804d0], edx
mov dword ptr ds:[unk_c804d4], eax
xor ecx, ecx
mov eax, dword ptr [esp + 0Ch]
mov ch, byte ptr [eax + 3]
movzx edx, byte ptr [eax + 1]
pop esi
mov cl, byte ptr [eax]
movzx eax, byte ptr [eax + 2]
shl ecx, 8
or ecx, edx
shl ecx, 8
or ecx, eax
mov dword ptr ds:[unk_c804cc], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
