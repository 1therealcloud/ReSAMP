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
public _ZN9CSprite2d11SetVerticesEffffffffRK5CRGBAS2_S2_S2_
.text segment byte public use32 'CODE'
_ZN9CSprite2d11SetVerticesEffffffffRK5CRGBAS2_S2_S2_:
fld dword ptr ds:[_ZN9CSprite2d11NearScreenZE]
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
fst dword ptr ds:[unk_c80470]
mov dword ptr ds:[unk_c8046c], ecx
mov edx, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
xor ecx, ecx
mov dword ptr ds:[_ZN9CSprite2d10maVerticesE], eax
mov eax, dword ptr [esp + 02Ch]
mov dword ptr ds:[unk_c80474], edx
mov dword ptr ds:[unk_c8047c], 0
mov dword ptr ds:[unk_c80480], 0
mov ch, byte ptr [eax + 3]
movzx edx, byte ptr [eax + 1]
mov cl, byte ptr [eax]
movzx eax, byte ptr [eax + 2]
fst dword ptr ds:[unk_c8048c]
mov dword ptr ds:[unk_c80498], 03F800000h
mov dword ptr ds:[unk_c8049c], 0
shl ecx, 8
or ecx, edx
mov edx, dword ptr [esp + 020h]
shl ecx, 8
or ecx, eax
mov eax, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
mov dword ptr ds:[unk_c80478], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr ds:[unk_c80484], ecx
xor ecx, ecx
mov dword ptr ds:[unk_c80490], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr ds:[unk_c80488], edx
mov ch, byte ptr [eax + 3]
movzx edx, byte ptr [eax + 1]
mov cl, byte ptr [eax]
movzx eax, byte ptr [eax + 2]
fst dword ptr ds:[unk_c804a8]
mov dword ptr ds:[unk_c804b4], 03F800000h
mov dword ptr ds:[unk_c804b8], 03F800000h
shl ecx, 8
or ecx, edx
mov edx, dword ptr [esp + 010h]
shl ecx, 8
or ecx, eax
mov eax, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
mov dword ptr ds:[unk_c80494], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr ds:[unk_c804a0], ecx
xor ecx, ecx
mov dword ptr ds:[unk_c804ac], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr ds:[unk_c804a4], edx
mov ch, byte ptr [eax + 3]
movzx edx, byte ptr [eax + 1]
mov cl, byte ptr [eax]
movzx eax, byte ptr [eax + 2]
fstp dword ptr ds:[unk_c804c4]
mov dword ptr ds:[unk_c804d0], 0
mov dword ptr ds:[unk_c804d4], 03F800000h
shl ecx, 8
or ecx, edx
mov edx, dword ptr [esp + 8]
shl ecx, 8
or ecx, eax
mov eax, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
mov dword ptr ds:[unk_c804b0], ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr ds:[unk_c804bc], ecx
mov dword ptr ds:[unk_c804c8], eax
mov eax, dword ptr [esp + 024h]
xor ecx, ecx
mov dword ptr ds:[unk_c804c0], edx
mov ch, byte ptr [eax + 3]
movzx edx, byte ptr [eax + 1]
mov cl, byte ptr [eax]
movzx eax, byte ptr [eax + 2]
shl ecx, 8
or ecx, edx
shl ecx, 8
or ecx, eax
mov dword ptr ds:[unk_c804cc], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
