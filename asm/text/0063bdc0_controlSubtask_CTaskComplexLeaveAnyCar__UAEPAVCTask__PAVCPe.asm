.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?controlSubtask@CTaskComplexLeaveAnyCar@@UAEPAVCTask@@PAVCPed@@@Z
.text segment byte public use32 'CODE'
?controlSubtask@CTaskComplexLeaveAnyCar@@UAEPAVCTask@@PAVCPed@@@Z:
mov eax, dword ptr [ecx + 8]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
