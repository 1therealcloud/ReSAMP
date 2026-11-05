.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?makeAbortable@CTaskSimpleSay@@UAE_NPAVCPed@@IPAVCEvent@@@Z
.text segment byte public use32 'CODE'
?makeAbortable@CTaskSimpleSay@@UAE_NPAVCPed@@IPAVCEvent@@@Z:
mov al, 1
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
