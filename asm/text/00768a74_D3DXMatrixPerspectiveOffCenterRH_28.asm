.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858ca0:byte
public _D3DXMatrixPerspectiveOffCenterRH@28
.text segment byte public use32 'CODE'
_D3DXMatrixPerspectiveOffCenterRH@28:
push ebp
mov ebp, esp
fld dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 8]
fsub dword ptr [ebp + 0Ch]
mov dword ptr [eax + 02Ch], 0BF800000h
fdivr dword ptr ds:[fOne]
fld dword ptr [ebp + 018h]
fsub dword ptr [ebp + 014h]
fdivr dword ptr ds:[fOne]
fld dword ptr ds:[unk_858ca0]
fld st(2)
fmul dword ptr [ebp + 01Ch]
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
fld st(1)
fmul dword ptr [ebp + 01Ch]
fmul st(0), st(1)
fstp dword ptr [eax + 014h]
fstp st(0)
fldz
fstp dword ptr [eax + 018h]
fldz
fstp dword ptr [eax + 01Ch]
fld dword ptr [ebp + 0Ch]
fadd dword ptr [ebp + 010h]
fmul st(0), st(2)
fstp dword ptr [eax + 020h]
fld dword ptr [ebp + 014h]
fadd dword ptr [ebp + 018h]
fmul st(0), st(1)
fstp dword ptr [eax + 024h]
fstp st(0)
fstp st(0)
fld dword ptr [ebp + 01Ch]
fsub dword ptr [ebp + 020h]
fdivr dword ptr [ebp + 020h]
fst dword ptr [eax + 028h]
fldz
fstp dword ptr [eax + 030h]
fldz
fstp dword ptr [eax + 034h]
fmul dword ptr [ebp + 01Ch]
fstp dword ptr [eax + 038h]
fldz
fstp dword ptr [eax + 03Ch]
pop ebp
ret 01Ch
.text ends
end
