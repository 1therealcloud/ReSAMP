.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
public _D3DXMatrixPerspectiveFovRH@20
.text segment byte public use32 'CODE'
_D3DXMatrixPerspectiveFovRH@20:
push ebp
mov ebp, esp
sub esp, 010h
fld dword ptr [ebp + 0Ch]
lea eax, [ebp + 0Ch]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [ebp - 0Ch], eax
lea eax, [ebp - 4]
mov dword ptr [ebp - 010h], eax
fstp dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 010h]
mov edx, dword ptr [ebp - 0Ch]
fld dword ptr [ebp - 8]
fsincos
fstp dword ptr [edx]
fstp dword ptr [eax]
fld dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 8]
fdiv dword ptr [ebp - 4]
mov dword ptr [eax + 02Ch], 0BF800000h
fld dword ptr [ebp + 010h]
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
leave
ret 014h
.text ends
end
