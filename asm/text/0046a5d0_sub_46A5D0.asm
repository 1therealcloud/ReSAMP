.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CEntitySeekPosCalculator@@6B@:byte
public _sub_46A5D0
.text segment byte public use32 'CODE'
_sub_46A5D0:
mov eax, ecx
mov dword ptr [eax], offset ??_7CEntitySeekPosCalculator@@6B@
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
