.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CSprite16m_f2DNearScreenZE:byte
extern _ZN7CSprite21m_fRecipNearClipPlaneE:byte
public _ZN7CSprite14Set4Vertices2DEP14RwOpenGLVertexRK5CRectRK5CRGBAS7_S7_S7_
.text segment byte public use32 'CODE'
_ZN7CSprite14Set4Vertices2DEP14RwOpenGLVertexRK5CRectRK5CRGBAS7_S7_S7_:
fld dword ptr ds:[_ZN7CSprite16m_f2DNearScreenZE]
mov eax, dword ptr [esp + 4]
fld dword ptr ds:[_ZN7CSprite21m_fRecipNearClipPlaneE]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ecx]
fld st(1)
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 0Ch]
fstp dword ptr [eax + 8]
mov dword ptr [eax + 4], edx
fst dword ptr [eax + 0Ch]
xor edx, edx
push ebx
fld st(1)
push ebp
push esi
mov esi, dword ptr [esp + 020h]
xor ebp, ebp
mov dword ptr [eax + 014h], ebp
mov dword ptr [eax + 018h], ebp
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
fstp dword ptr [eax + 024h]
mov dword ptr [eax + 020h], edx
mov esi, dword ptr [esp + 028h]
fst dword ptr [eax + 028h]
mov dword ptr [eax + 034h], ebp
fld st(1)
xor edx, edx
mov edi, 03F800000h
mov dword ptr [eax + 030h], edi
mov dh, byte ptr [esi + 3]
movzx ebx, byte ptr [esi + 1]
mov dl, byte ptr [esi]
movzx esi, byte ptr [esi + 2]
shl edx, 8
or edx, ebx
shl edx, 8
or edx, esi
mov esi, dword ptr [esp + 020h]
mov dword ptr [eax + 02Ch], edx
mov edx, dword ptr [ecx + 8]
mov dword ptr [eax + 038h], edx
mov edx, dword ptr [ecx + 4]
fstp dword ptr [eax + 040h]
mov dword ptr [eax + 03Ch], edx
fst dword ptr [eax + 044h]
mov dword ptr [eax + 04Ch], edi
mov dword ptr [eax + 050h], edi
fxch st(1)
movzx ebx, byte ptr [esi + 1]
xor edx, edx
mov dh, byte ptr [esi + 3]
mov dl, byte ptr [esi]
movzx esi, byte ptr [esi + 2]
shl edx, 8
or edx, ebx
shl edx, 8
or edx, esi
mov dword ptr [eax + 048h], edx
mov edx, dword ptr [ecx]
mov dword ptr [eax + 054h], edx
mov ecx, dword ptr [ecx + 4]
fstp dword ptr [eax + 05Ch]
mov dword ptr [eax + 058h], ecx
mov ecx, dword ptr [esp + 01Ch]
fstp dword ptr [eax + 060h]
mov dword ptr [eax + 068h], ebp
mov dword ptr [eax + 06Ch], edi
xor edx, edx
mov dh, byte ptr [ecx + 3]
movzx esi, byte ptr [ecx + 1]
pop edi
mov dl, byte ptr [ecx]
movzx ecx, byte ptr [ecx + 2]
shl edx, 8
or edx, esi
pop esi
shl edx, 8
or edx, ecx
pop ebp
mov dword ptr [eax + 064h], edx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
