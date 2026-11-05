.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _sub_4C5530
.text segment byte public use32 'CODE'
_sub_4C5530:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE], eax
ret
.text ends
end
