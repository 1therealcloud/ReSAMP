.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CEntitySeekPosCalculatorRadiusAngleOffset@@6B@:byte
public _85A384__constructor
.text segment byte public use32 'CODE'
_85A384__constructor:
mov edx, dword ptr [esp + 8]
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], offset ??_7CEntitySeekPosCalculatorRadiusAngleOffset@@6B@
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], edx
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
