.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _ZN10CModelInfo12GetModelInfoE
.text segment byte public use32 'CODE'
_ZN10CModelInfo12GetModelInfoE:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
ret
db 090h,090h,090h,090h
.text ends
end
