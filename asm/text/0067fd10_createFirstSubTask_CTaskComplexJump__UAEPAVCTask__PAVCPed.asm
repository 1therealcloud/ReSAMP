.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexJump__createJumpSubtask:near
public ?createFirstSubTask@CTaskComplexJump@@UAEPAVCTask@@PAVCPed@@@Z
.text segment byte public use32 'CODE'
?createFirstSubTask@CTaskComplexJump@@UAEPAVCTask@@PAVCPed@@@Z:
mov eax, dword ptr [esp + 4]
push eax
push 0D2h
call near ptr CTaskComplexJump__createJumpSubtask
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
