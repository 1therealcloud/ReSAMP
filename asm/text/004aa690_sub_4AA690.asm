.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
public _sub_4AA690
.text segment byte public use32 'CODE'
_sub_4AA690:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax]
add ecx, 010h
fadd dword ptr [ecx + 030h]
push ecx
fstp dword ptr [ecx + 030h]
fld dword ptr [eax + 4]
fadd dword ptr [ecx + 034h]
fstp dword ptr [ecx + 034h]
fld dword ptr [eax + 8]
fadd dword ptr [ecx + 038h]
fstp dword ptr [ecx + 038h]
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
pop ecx
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
