.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z17GetTextureCornersiiP9CVector2D
.text segment byte public use32 'CODE'
_Z17GetTextureCornersiiP9CVector2D:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [esp + 8]
add edx, -6
imul edx, edx, 01F4h
mov ecx, 5
sub ecx, eax
mov eax, dword ptr [esp + 0Ch]
imul ecx, ecx, 01F4h
mov dword ptr [esp + 4], edx
add edx, 01F4h
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], ecx
add ecx, 01F4h
fld st(0)
fstp dword ptr [eax]
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], edx
fst dword ptr [eax + 4]
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], ecx
fst dword ptr [eax + 8]
fxch st(1)
fstp dword ptr [eax + 0Ch]
fstp dword ptr [eax + 010h]
fild dword ptr [esp + 4]
fst dword ptr [eax + 014h]
fxch st(1)
fstp dword ptr [eax + 018h]
fstp dword ptr [eax + 01Ch]
ret
db 090h,090h,090h,090h
.text ends
end
