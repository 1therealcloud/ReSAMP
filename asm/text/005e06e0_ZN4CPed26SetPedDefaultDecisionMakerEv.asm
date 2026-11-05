.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi:near
public _ZN4CPed26SetPedDefaultDecisionMakerEv
public loc_5e06ef
public loc_5e06fd
public loc_5e071d
.text segment byte public use32 'CODE'
_ZN4CPed26SetPedDefaultDecisionMakerEv:
mov eax, dword ptr [ecx + 0598h]
test eax, eax
je short loc_5e06ef
cmp eax, 1
jne short loc_5e06fd
loc_5e06ef:
mov ecx, dword ptr [ecx + 047Ch]
push -2
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
ret
loc_5e06fd:
cmp byte ptr [ecx + 0484h], 2
je short loc_5e071d
mov eax, dword ptr [ecx + 059Ch]
movsx edx, byte ptr [eax + 032h]
mov ecx, dword ptr [ecx + 047Ch]
push edx
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
ret
loc_5e071d:
mov ecx, dword ptr [ecx + 047Ch]
push -1
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
ret
db 090h,090h,090h,090h,090h
.text ends
end
