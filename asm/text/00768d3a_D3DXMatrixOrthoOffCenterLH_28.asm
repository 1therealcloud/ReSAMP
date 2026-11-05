.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858ca0:byte
public _D3DXMatrixOrthoOffCenterLH@28
.text segment byte public use32 'CODE'
_D3DXMatrixOrthoOffCenterLH@28:
push ebp
mov ebp, esp
push ecx
fld dword ptr ds:[fOne]
mov eax, dword ptr [ebp + 8]
fld dword ptr [ebp + 010h]
fsub dword ptr [ebp + 0Ch]
fdivr st(0), st(1)
fld dword ptr [ebp + 018h]
fsub dword ptr [ebp + 014h]
fdivr st(0), st(2)
fstp dword ptr [ebp - 4]
fld dword ptr ds:[unk_858ca0]
fld st(1)
fmul st(0), st(1)
fstp dword ptr [eax]
fldz
fstp dword ptr [eax + 4]
fldz
fstp dword ptr [eax + 8]
fldz
fstp dword ptr [eax + 0Ch]
fldz
fstp dword ptr [eax + 010h]
fld dword ptr [ebp - 4]
fmul st(0), st(1)
fstp dword ptr [eax + 014h]
fstp st(0)
fldz
fstp dword ptr [eax + 018h]
fldz
fstp dword ptr [eax + 01Ch]
fldz
fstp dword ptr [eax + 020h]
fldz
fstp dword ptr [eax + 024h]
fld dword ptr [ebp + 020h]
fsub dword ptr [ebp + 01Ch]
fdivr st(0), st(2)
fst dword ptr [ebp + 8]
fstp dword ptr [eax + 028h]
fldz
fstp dword ptr [eax + 02Ch]
fld dword ptr [ebp + 0Ch]
fadd dword ptr [ebp + 010h]
fmul st(0), st(1)
fchs
fstp dword ptr [eax + 030h]
fstp st(0)
fstp st(0)
fld dword ptr [ebp + 014h]
fadd dword ptr [ebp + 018h]
fmul dword ptr [ebp - 4]
fchs
fstp dword ptr [eax + 034h]
fld dword ptr [ebp + 8]
fmul dword ptr [ebp + 01Ch]
fchs
fstp dword ptr [eax + 038h]
fld1
fstp dword ptr [eax + 03Ch]
leave
ret 01Ch
.text ends
end
