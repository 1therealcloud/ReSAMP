.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3DXMatrixPerspectiveRH@20
.text segment byte public use32 'CODE'
_D3DXMatrixPerspectiveRH@20:
push ebp
mov ebp, esp
fld dword ptr [ebp + 014h]
mov eax, dword ptr [ebp + 8]
db 0DCh,0C0h ; fadd st(0), st(0)
mov dword ptr [eax + 02Ch], 0BF800000h
fld dword ptr [ebp + 0Ch]
fdivr st(0), st(1)
fstp dword ptr [eax]
fldz
fstp dword ptr [eax + 4]
fldz
fstp dword ptr [eax + 8]
fldz
fstp dword ptr [eax + 0Ch]
fldz
fstp dword ptr [eax + 010h]
fdiv dword ptr [ebp + 010h]
fstp dword ptr [eax + 014h]
fldz
fstp dword ptr [eax + 018h]
fldz
fstp dword ptr [eax + 01Ch]
fldz
fstp dword ptr [eax + 020h]
fldz
fstp dword ptr [eax + 024h]
fld dword ptr [ebp + 014h]
fsub dword ptr [ebp + 018h]
fdivr dword ptr [ebp + 018h]
fst dword ptr [eax + 028h]
fldz
fstp dword ptr [eax + 030h]
fldz
fstp dword ptr [eax + 034h]
fmul dword ptr [ebp + 014h]
fstp dword ptr [eax + 038h]
fldz
fstp dword ptr [eax + 03Ch]
pop ebp
ret 014h
.text ends
end
