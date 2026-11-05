.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CPedType39PoliceDontCareAboutCrimesAgainstPedTypeEi:near
public _ZNK16CEventGunAimedAt19ReportCriminalEventEP4CPed
public loc_4b09fa
.text segment byte public use32 'CODE'
_ZNK16CEventGunAimedAt19ReportCriminalEventEP4CPed:
mov eax, dword ptr [ecx]
call dword ptr [eax + 01Ch]
test al, al
je short loc_4b09fa
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx + 0598h]
push edx
call near ptr _ZN8CPedType39PoliceDontCareAboutCrimesAgainstPedTypeEi
pop ecx
loc_4b09fa:
ret 4
db 090h,090h,090h
.text ends
end
