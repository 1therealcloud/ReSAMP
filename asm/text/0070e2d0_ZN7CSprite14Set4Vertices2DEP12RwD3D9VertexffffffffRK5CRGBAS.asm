.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CSprite16m_f2DNearScreenZE:byte
extern _ZN7CSprite21m_fRecipNearClipPlaneE:byte
public _ZN7CSprite14Set4Vertices2DEP12RwD3D9VertexffffffffRK5CRGBAS4_S4_S4_
.text segment byte public use32 'CODE'
_ZN7CSprite14Set4Vertices2DEP12RwD3D9VertexffffffffRK5CRGBAS4_S4_S4_:
fld dword ptr ds:[_ZN7CSprite16m_f2DNearScreenZE]
mov eax, dword ptr [esp + 4]
fld dword ptr ds:[_ZN7CSprite21m_fRecipNearClipPlaneE]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], ecx
fld dword ptr [esp + 018h]
fstp dword ptr [eax]
mov ecx, dword ptr [esp + 030h]
xor edx, edx
fld st(1)
fstp dword ptr [eax + 8]
push ebx
push esi
fst dword ptr [eax + 0Ch]
push edi
xor edi, edi
fld st(1)
mov dword ptr [eax + 014h], edi
mov dword ptr [eax + 018h], edi
mov dh, byte ptr [ecx + 3]
movzx esi, byte ptr [ecx + 1]
mov dl, byte ptr [ecx]
movzx ecx, byte ptr [ecx + 2]
shl edx, 8
or edx, esi
shl edx, 8
or edx, ecx
mov dword ptr [eax + 010h], edx
fstp dword ptr [eax + 024h]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [eax + 01Ch], edx
fst dword ptr [eax + 028h]
mov ecx, dword ptr [esp + 030h]
fld st(1)
mov dword ptr [eax + 020h], ecx
mov ecx, dword ptr [esp + 040h]
mov dword ptr [eax + 034h], edi
xor edx, edx
mov esi, 03F800000h
mov dword ptr [eax + 030h], esi
mov dh, byte ptr [ecx + 3]
movzx ebx, byte ptr [ecx + 1]
mov dl, byte ptr [ecx]
movzx ecx, byte ptr [ecx + 2]
shl edx, 8
or edx, ebx
shl edx, 8
or edx, ecx
mov ecx, dword ptr [esp + 020h]
mov dword ptr [eax + 02Ch], edx
fstp dword ptr [eax + 040h]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 038h], edx
fst dword ptr [eax + 044h]
mov dword ptr [eax + 03Ch], ecx
fxch st(1)
mov ecx, dword ptr [esp + 038h]
mov dword ptr [eax + 04Ch], esi
mov dword ptr [eax + 050h], esi
movzx ebx, byte ptr [ecx + 1]
xor edx, edx
mov dh, byte ptr [ecx + 3]
mov dl, byte ptr [ecx]
movzx ecx, byte ptr [ecx + 2]
shl edx, 8
or edx, ebx
shl edx, 8
or edx, ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + 048h], edx
fstp dword ptr [eax + 05Ch]
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + 054h], edx
fstp dword ptr [eax + 060h]
mov dword ptr [eax + 058h], ecx
mov ecx, dword ptr [esp + 034h]
xor edx, edx
mov dword ptr [eax + 068h], edi
mov dword ptr [eax + 06Ch], esi
mov dh, byte ptr [ecx + 3]
mov dl, byte ptr [ecx]
movzx esi, byte ptr [ecx + 1]
movzx ecx, byte ptr [ecx + 2]
shl edx, 8
or edx, esi
pop edi
shl edx, 8
or edx, ecx
pop esi
mov dword ptr [eax + 064h], edx
pop ebx
ret
db 090h,090h,090h
.text ends
end
