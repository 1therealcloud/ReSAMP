.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi:near
public ?processPed@CTaskSimpleSetCharDecisionMaker@@UAE_NPAVCPed@@@Z
.text segment byte public use32 'CODE'
?processPed@CTaskSimpleSetCharDecisionMaker@@UAE_NPAVCPed@@@Z:
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 4]
mov ecx, dword ptr [ecx + 047Ch]
push eax
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
