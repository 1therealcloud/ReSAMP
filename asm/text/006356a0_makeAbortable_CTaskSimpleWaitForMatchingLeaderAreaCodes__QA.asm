.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?makeAbortable@CTaskSimpleWaitForMatchingLeaderAreaCodes@@QAE_NPAVCPed@@IPAVCEvent@@@Z
public loc_6356b4
.text segment byte public use32 'CODE'
?makeAbortable@CTaskSimpleWaitForMatchingLeaderAreaCodes@@QAE_NPAVCPed@@IPAVCEvent@@@Z:
cmp dword ptr [esp + 8], 2
jne short loc_6356b4
mov eax, dword ptr [esp + 4]
or dword ptr [eax + 01Ch], 1
mov al, 1
ret 0Ch
loc_6356b4:
xor al, al
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
