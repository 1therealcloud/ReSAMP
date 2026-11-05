.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
public _ZNK16CEventGunAimedAt15IsCriminalEventEv
public loc_4b09d3
.text segment byte public use32 'CODE'
_ZNK16CEventGunAimedAt15IsCriminalEventEv:
mov ecx, dword ptr [ecx + 014h]
test ecx, ecx
je short loc_4b09d3
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4b09d3
mov al, 1
ret
loc_4b09d3:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
