.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14CBaseModelInfo6AddRefEv:near
public _ZN7CObject12RefModelInfoEi
.text segment byte public use32 'CODE'
_ZN7CObject12RefModelInfoEi:
mov eax, dword ptr [esp + 4]
mov word ptr [ecx + 014Ah], ax
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
call near ptr _ZN14CBaseModelInfo6AddRefEv
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
