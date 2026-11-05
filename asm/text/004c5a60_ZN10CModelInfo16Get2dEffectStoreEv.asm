.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _d2fxModels:byte
public _ZN10CModelInfo16Get2dEffectStoreEv
.text segment byte public use32 'CODE'
_ZN10CModelInfo16Get2dEffectStoreEv:
mov eax, offset _d2fxModels
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
