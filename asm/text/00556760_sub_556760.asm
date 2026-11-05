.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _sub_556760
.text segment byte public use32 'CODE'
_sub_556760:
mov eax, dword ptr [esp + 4]
movsx ecx, word ptr [eax + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
fld dword ptr [eax + 014h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
