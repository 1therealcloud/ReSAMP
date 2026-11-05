.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming19SetModelIsDeletableEi:near
public _ZN10CStreaming22SetModelTxdIsDeletableEi
.text segment byte public use32 'CODE'
_ZN10CStreaming22SetModelTxdIsDeletableEi:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx edx, word ptr [ecx + 0Ah]
add edx, 04E20h
mov dword ptr [esp + 4], edx
jmp near ptr _ZN10CStreaming19SetModelIsDeletableEi
db 090h,090h
.text ends
end
