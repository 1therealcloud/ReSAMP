.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?createEvasiveDiveSubTask@CTaskComplexEvasiveDiveAndGetUp@@QAEPAVCTask@@I@Z:near
public ?createFirstSubTask@CTaskComplexEvasiveDiveAndGetUp@@UAEPAVCTask@@PAVCPed@@@Z
public loc_6560b7
.text segment byte public use32 'CODE'
?createFirstSubTask@CTaskComplexEvasiveDiveAndGetUp@@UAEPAVCTask@@PAVCPed@@@Z:
mov al, byte ptr [ecx + 020h]
test al, al
mov dword ptr [esp + 4], 0386h
jne short loc_6560b7
mov dword ptr [esp + 4], 01F7h
loc_6560b7:
jmp near ptr ?createEvasiveDiveSubTask@CTaskComplexEvasiveDiveAndGetUp@@QAEPAVCTask@@I@Z
db 090h,090h,090h,090h
.text ends
end
