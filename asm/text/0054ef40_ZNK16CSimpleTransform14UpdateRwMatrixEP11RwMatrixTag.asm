.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
public _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
.text segment byte public use32 'CODE'
_ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:
fld dword ptr [ecx + 0Ch]
mov eax, dword ptr [esp + 4]
fcos
xor edx, edx
push eax
fld dword ptr [ecx + 0Ch]
fsin
mov dword ptr [eax + 8], edx
mov dword ptr [eax + 018h], edx
mov dword ptr [eax + 020h], edx
mov dword ptr [eax + 024h], edx
mov dword ptr [eax + 028h], 03F800000h
fld st(1)
fstp dword ptr [eax]
fst dword ptr [eax + 4]
fchs
fstp dword ptr [eax + 010h]
fstp dword ptr [eax + 014h]
mov edx, dword ptr [ecx]
mov dword ptr [eax + 030h], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 034h], edx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 038h], ecx
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
pop ecx
ret 4
db 090h,090h,090h
.text ends
end
