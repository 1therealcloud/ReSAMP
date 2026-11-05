.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CEntitySeekPosCalculator@@6B@:byte
public ??1CEntitySeekPosCalculator@@QAE@XZ
.text segment byte public use32 'CODE'
??1CEntitySeekPosCalculator@@QAE@XZ:
mov dword ptr [ecx], offset ??_7CEntitySeekPosCalculator@@6B@
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
