.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskSimpleWaitUntilAreaCodesMatch@@UAE@XZ:near
extern ??_7CTaskSimpleWaitForMatchingLeaderAreaCodes@@6B@:byte
public ??1CTaskSimpleWaitForMatchingLeaderAreaCodes@@UAE@XZ
.text segment byte public use32 'CODE'
??1CTaskSimpleWaitForMatchingLeaderAreaCodes@@UAE@XZ:
mov dword ptr [ecx], offset ??_7CTaskSimpleWaitForMatchingLeaderAreaCodes@@6B@
jmp near ptr ??1CTaskSimpleWaitUntilAreaCodesMatch@@UAE@XZ
db 090h,090h,090h,090h,090h
.text ends
end
