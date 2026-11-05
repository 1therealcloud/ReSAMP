.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CEntitySeekPosCalculatorRadiusAngleOffset@@6B@:byte
public _85A384__constructor2
.text segment byte public use32 'CODE'
_85A384__constructor2:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax], offset ??_7CEntitySeekPosCalculatorRadiusAngleOffset@@6B@
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
