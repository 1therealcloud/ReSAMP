.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?makeAbortable@CTaskSimpleWaitUntilAreaCodesMatch@@QAE_NPAVCPed@@I@PAVCEvent@@@Z
.text segment byte public use32 'CODE'
?makeAbortable@CTaskSimpleWaitUntilAreaCodesMatch@@QAE_NPAVCPed@@I@PAVCEvent@@@Z:
mov ecx, dword ptr [esp + 8]
xor eax, eax
cmp ecx, 2
sete al
ret 0Ch
db 090h
.text ends
end
