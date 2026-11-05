.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
public _ZN10FxSystem_c12SetOffsetPosEP5RwV3d
.text segment byte public use32 'CODE'
_ZN10FxSystem_c12SetOffsetPosEP5RwV3d:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax]
mov dword ptr [ecx + 040h], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 044h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 048h], eax
add ecx, 010h
push ecx
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
