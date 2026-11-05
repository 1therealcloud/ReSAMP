.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?processPed@CTaskSimpleUninterruptable@@UAE_NPAVCPed@@@Z
.text segment byte public use32 'CODE'
?processPed@CTaskSimpleUninterruptable@@UAE_NPAVCPed@@@Z:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
