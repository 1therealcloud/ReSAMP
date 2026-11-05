.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CSprite2d11NearScreenZE:byte
extern _ZN9CSprite2d13RecipNearClipE:byte
public _ZN9CSprite2d11SetVerticesEP12RwD3D9VertexRK5CRectRK5CRGBAS7_S7_S7_ffffffff
.text segment byte public use32 'CODE'
_ZN9CSprite2d11SetVerticesEP12RwD3D9VertexRK5CRectRK5CRGBAS7_S7_S7_ffffffff:
mov eax, dword ptr [esp + 4]
fld dword ptr ds:[_ZN9CSprite2d11NearScreenZE]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 0Ch]
fst dword ptr [eax + 8]
mov dword ptr [eax + 4], edx
mov edx, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 014h], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [eax + 018h], edx
xor edx, edx
push esi
mov esi, dword ptr [esp + 018h]
mov dh, byte ptr [esi + 3]
push edi
movzx edi, byte ptr [esi + 1]
mov dl, byte ptr [esi]
movzx esi, byte ptr [esi + 2]
shl edx, 8
or edx, edi
shl edx, 8
or edx, esi
mov dword ptr [eax + 010h], edx
mov edx, dword ptr [ecx + 8]
mov dword ptr [eax + 01Ch], edx
mov edx, dword ptr [ecx + 0Ch]
fst dword ptr [eax + 024h]
mov dword ptr [eax + 020h], edx
mov edx, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
mov dword ptr [eax + 028h], edx
mov edx, dword ptr [esp + 02Ch]
mov esi, dword ptr [esp + 020h]
mov dword ptr [eax + 030h], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [eax + 034h], edx
movzx edi, byte ptr [esi + 1]
xor edx, edx
mov dh, byte ptr [esi + 3]
mov dl, byte ptr [esi]
movzx esi, byte ptr [esi + 2]
shl edx, 8
or edx, edi
shl edx, 8
or edx, esi
mov esi, dword ptr [esp + 018h]
mov dword ptr [eax + 02Ch], edx
mov edx, dword ptr [ecx + 8]
mov dword ptr [eax + 038h], edx
mov edx, dword ptr [ecx + 4]
fst dword ptr [eax + 040h]
mov dword ptr [eax + 03Ch], edx
mov edx, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
mov dword ptr [eax + 044h], edx
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [eax + 04Ch], edx
mov edx, dword ptr [esp + 040h]
mov dword ptr [eax + 050h], edx
movzx edi, byte ptr [esi + 1]
xor edx, edx
mov dh, byte ptr [esi + 3]
mov dl, byte ptr [esi]
movzx esi, byte ptr [esi + 2]
shl edx, 8
or edx, edi
shl edx, 8
or edx, esi
mov dword ptr [eax + 048h], edx
mov edx, dword ptr [ecx]
mov dword ptr [eax + 054h], edx
mov ecx, dword ptr [ecx + 4]
fstp dword ptr [eax + 05Ch]
mov dword ptr [eax + 058h], ecx
mov edx, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 060h], edx
mov edx, dword ptr [esp + 038h]
mov dword ptr [eax + 068h], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 06Ch], edx
movzx esi, byte ptr [ecx + 1]
xor edx, edx
mov dh, byte ptr [ecx + 3]
pop edi
mov dl, byte ptr [ecx]
movzx ecx, byte ptr [ecx + 2]
shl edx, 8
or edx, esi
shl edx, 8
or edx, ecx
mov dword ptr [eax + 064h], edx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
