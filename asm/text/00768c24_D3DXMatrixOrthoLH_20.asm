.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858ca0:byte
public _D3DXMatrixOrthoLH@20
.text segment byte public use32 'CODE'
_D3DXMatrixOrthoLH@20:
push ebp
mov ebp, esp
fld dword ptr ds:[unk_858ca0]
mov eax, dword ptr [ebp + 8]
fdiv dword ptr [ebp + 0Ch]
fstp dword ptr [eax]
fldz
fstp dword ptr [eax + 4]
fldz
fstp dword ptr [eax + 8]
fldz
fstp dword ptr [eax + 0Ch]
fldz
fstp dword ptr [eax + 010h]
fld dword ptr ds:[unk_858ca0]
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
fld dword ptr [ebp + 018h]
fsub dword ptr [ebp + 014h]
fdivr dword ptr ds:[fOne]
fst dword ptr [eax + 028h]
fldz
fstp dword ptr [eax + 02Ch]
fldz
fstp dword ptr [eax + 030h]
fldz
fstp dword ptr [eax + 034h]
fmul dword ptr [ebp + 014h]
fchs
fstp dword ptr [eax + 038h]
fld1
fstp dword ptr [eax + 03Ch]
pop ebp
ret 014h
.text ends
end
