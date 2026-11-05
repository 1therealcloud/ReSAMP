.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CEntitySeekPosCalculatorStandard@@6B@:byte
public _sub_46A600
.text segment byte public use32 'CODE'
_sub_46A600:
mov eax, ecx
mov dword ptr [eax], offset ??_7CEntitySeekPosCalculatorStandard@@6B@
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
