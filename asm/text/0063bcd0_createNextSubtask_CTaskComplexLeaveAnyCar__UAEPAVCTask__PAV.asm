.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?createNextSubtask@CTaskComplexLeaveAnyCar@@UAEPAVCTask@@PAVCPed@@@Z
.text segment byte public use32 'CODE'
?createNextSubtask@CTaskComplexLeaveAnyCar@@UAEPAVCTask@@PAVCPed@@@Z:
xor eax, eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
