.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?makeAbortable@CTaskSimpleTogglePedThreatScanner@@UAE_NPAVCPed@@IPAVCEvent@@@Z
.text segment byte public use32 'CODE'
?makeAbortable@CTaskSimpleTogglePedThreatScanner@@UAE_NPAVCPed@@IPAVCEvent@@@Z:
xor al, al
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
