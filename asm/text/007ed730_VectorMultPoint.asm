.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _VectorMultPoint
.text segment byte public use32 'CODE'
_VectorMultPoint:
push ecx
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
fld dword ptr [eax]
fld st(0)
fmul dword ptr [ecx]
fld dword ptr [ecx + 4]
fmul st(0), st(2)
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], edx
fstp dword ptr [esp + 010h]
fld dword ptr [ecx + 8]
fmul st(0), st(2)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [ecx + 010h]
fmul dword ptr [esp + 0Ch]
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [ecx + 014h]
fmul dword ptr [esp + 0Ch]
fadd dword ptr [esp + 010h]
fld dword ptr [ecx + 018h]
fmul dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [esp + 8]
db 0D8h,044h,024h,00h ; fadd dword ptr [esp]
fld dword ptr [ecx + 024h]
fmul dword ptr [esp + 0Ch]
fadd st(0), st(2)
fstp dword ptr [esp + 010h]
fld dword ptr [ecx + 028h]
fmul dword ptr [esp + 0Ch]
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [ecx + 020h]
fmul dword ptr [esp + 0Ch]
fadd st(0), st(2)
fadd dword ptr [ecx + 030h]
fstp dword ptr [eax]
fld dword ptr [ecx + 034h]
fadd dword ptr [esp + 010h]
fstp dword ptr [eax + 4]
fld dword ptr [ecx + 038h]
fadd st(0), st(1)
fstp dword ptr [eax + 8]
fstp st(0)
fstp st(0)
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
