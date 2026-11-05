.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _sub_611470
.text segment byte public use32 'CODE'
_sub_611470:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 028h]
xor eax, eax
cmp edx, 4
sete al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
