.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CBArray:byte
public _Z14FindCBFunctionh
.text segment byte public use32 'CODE'
_Z14FindCBFunctionh:
movzx eax, byte ptr [esp + 4]
mov eax, dword ptr [eax*4 + CBArray]
ret
db 090h,090h,090h
.text ends
end
