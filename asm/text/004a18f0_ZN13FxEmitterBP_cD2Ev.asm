.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxPrimBP_cD2Ev:near
extern _ZTV13FxEmitterBP_c:byte
public _ZN13FxEmitterBP_cD2Ev
.text segment byte public use32 'CODE'
_ZN13FxEmitterBP_cD2Ev:
mov dword ptr [ecx], offset _ZTV13FxEmitterBP_c
jmp near ptr _ZN10FxPrimBP_cD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
