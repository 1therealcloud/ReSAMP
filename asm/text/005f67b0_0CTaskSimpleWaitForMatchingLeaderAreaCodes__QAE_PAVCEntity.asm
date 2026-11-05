.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleWaitUntilAreaCodesMatch@@QAE@PAVCEntity@@@Z:near
extern ??_7CTaskSimpleWaitForMatchingLeaderAreaCodes@@6B@:byte
public ??0CTaskSimpleWaitForMatchingLeaderAreaCodes@@QAE@PAVCEntity@@@Z
.text segment byte public use32 'CODE'
??0CTaskSimpleWaitForMatchingLeaderAreaCodes@@QAE@PAVCEntity@@@Z:
mov eax, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
call near ptr ??0CTaskSimpleWaitUntilAreaCodesMatch@@QAE@PAVCEntity@@@Z
xor al, al
mov byte ptr [esi + 024h], al
mov byte ptr [esi + 034h], al
mov dword ptr [esi], offset ??_7CTaskSimpleWaitForMatchingLeaderAreaCodes@@6B@
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
