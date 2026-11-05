.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
public loc_600b66
public loc_600b7c
public loc_600b82
public loc_600b9f
.text segment byte public use32 'CODE'
_ZN16CPedIntelligence23SetPedDecisionMakerTypeEi:
mov eax, dword ptr [ecx + 0B4h]
test eax, eax
jne short loc_600b66
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 0B8h], eax
jmp short loc_600b82
loc_600b66:
mov edx, dword ptr [esp + 4]
test edx, edx
jne short loc_600b7c
mov dword ptr [ecx + 0B8h], eax
mov dword ptr [ecx + 0B4h], edx
jmp short loc_600b82
loc_600b7c:
mov dword ptr [ecx + 0B4h], edx
loc_600b82:
cmp dword ptr [ecx + 0B4h], 7
jne short loc_600b9f
mov dword ptr [ecx + 0C8h], 040A00000h
mov dword ptr [ecx + 0C4h], 0Fh
loc_600b9f:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
