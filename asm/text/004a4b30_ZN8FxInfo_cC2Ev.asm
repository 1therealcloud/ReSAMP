.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV8FxInfo_c:byte
public _ZN8FxInfo_cC2Ev
.text segment byte public use32 'CODE'
_ZN8FxInfo_cC2Ev:
mov eax, ecx
mov dword ptr [eax], offset _ZTV8FxInfo_c
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
