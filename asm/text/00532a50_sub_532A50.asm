.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _sub_532A50
.text segment byte public use32 'CODE'
_sub_532A50:
mov eax, dword ptr [esp + 4]
movsx ecx, word ptr [eax + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
xor eax, eax
mov ax, word ptr [edx + 012h]
and eax, 07800h
cmp eax, 02800h
sete al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
