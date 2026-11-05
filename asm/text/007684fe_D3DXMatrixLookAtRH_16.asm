.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXVec3Normalize@8:near
public _D3DXMatrixLookAtRH@16
.text segment byte public use32 'CODE'
_D3DXMatrixLookAtRH@16:
push ebp
mov ebp, esp
sub esp, 024h
mov eax, dword ptr [ebp + 010h]
push ebx
mov ebx, dword ptr [ebp + 0Ch]
fld dword ptr [ebx]
push esi
fsub dword ptr [eax]
push edi
fstp dword ptr [ebp - 0Ch]
fld dword ptr [ebx + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [ebp - 8]
fld dword ptr [ebx + 8]
fsub dword ptr [eax + 8]
lea eax, [ebp - 0Ch]
push eax
lea eax, [ebp - 0Ch]
push eax
fstp dword ptr [ebp - 4]
call near ptr _D3DXVec3Normalize@8
fld dword ptr [ebp - 4]
mov eax, dword ptr [ebp + 014h]
fmul dword ptr [eax + 4]
lea esi, [ebp - 024h]
fld dword ptr [ebp - 8]
lea edi, [ebp - 018h]
fmul dword ptr [eax + 8]
fsubp st(1), st(0)
fstp dword ptr [ebp - 024h]
fld dword ptr [ebp - 0Ch]
fmul dword ptr [eax + 8]
fld dword ptr [ebp - 4]
fmul dword ptr [eax]
fsubp st(1), st(0)
fstp dword ptr [ebp - 020h]
fld dword ptr [ebp - 8]
fmul dword ptr [eax]
fld dword ptr [ebp - 0Ch]
fmul dword ptr [eax + 4]
lea eax, [ebp - 018h]
push eax
lea eax, [ebp - 018h]
fsubp st(1), st(0)
push eax
fstp dword ptr [ebp - 01Ch]
movsd
movsd
movsd
call near ptr _D3DXVec3Normalize@8
mov eax, dword ptr [ebp + 8]
fld dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 014h]
fmul dword ptr [ebp - 010h]
mov dword ptr [eax + 010h], ecx
fld dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 010h]
fmul dword ptr [ebp - 014h]
mov dword ptr [eax + 020h], ecx
fsubp st(1), st(0)
fld dword ptr [ebp - 4]
fmul dword ptr [ebp - 018h]
fld dword ptr [ebp - 0Ch]
fmul dword ptr [ebp - 010h]
fsubp st(1), st(0)
fld dword ptr [ebp - 0Ch]
fmul dword ptr [ebp - 014h]
fld dword ptr [ebp - 8]
fmul dword ptr [ebp - 018h]
fsubp st(1), st(0)
fld dword ptr [ebp - 018h]
fstp dword ptr [eax]
fld dword ptr [ebp - 018h]
fmul dword ptr [ebx]
fld dword ptr [ebp - 014h]
fmul dword ptr [ebx + 4]
faddp st(1), st(0)
fld dword ptr [ebp - 010h]
fmul dword ptr [ebx + 8]
faddp st(1), st(0)
fchs
fstp dword ptr [eax + 030h]
fld st(2)
fstp dword ptr [eax + 4]
mov ecx, dword ptr [ebp - 0Ch]
fld st(1)
pop edi
fstp dword ptr [eax + 014h]
pop esi
fst dword ptr [eax + 024h]
fld st(2)
fmul dword ptr [ebx]
fld st(2)
fmul dword ptr [ebx + 4]
faddp st(1), st(0)
fld st(1)
fmul dword ptr [ebx + 8]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [ebp - 8]
mov dword ptr [eax + 018h], ecx
faddp st(1), st(0)
mov ecx, dword ptr [ebp - 4]
mov dword ptr [eax + 028h], ecx
fchs
fstp dword ptr [eax + 034h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [ebp - 0Ch]
fmul dword ptr [ebx]
fld dword ptr [ebp - 8]
fmul dword ptr [ebx + 4]
faddp st(1), st(0)
fld dword ptr [ebp - 4]
fmul dword ptr [ebx + 8]
pop ebx
faddp st(1), st(0)
fchs
fstp dword ptr [eax + 038h]
fldz
fstp dword ptr [eax + 0Ch]
fldz
fstp dword ptr [eax + 01Ch]
fldz
fstp dword ptr [eax + 02Ch]
fld1
fstp dword ptr [eax + 03Ch]
leave
ret 010h
.text ends
end
