.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GW_WasOnMission:byte
extern _ZN9CGangWars11ProvocationE:byte
extern _ZN9CGangWars15bGangWarsActiveE:byte
extern _ZN9CGangWars16NumSpecificZonesE:byte
extern _ZN9CGangWars5StateE:byte
extern _ZN9CGangWars6State2E:byte
public _ZN9CGangWars17InitAtStartOfGameEv
.text segment byte public use32 'CODE'
_ZN9CGangWars17InitAtStartOfGameEv:
xor eax, eax
mov byte ptr ds:[_ZN9CGangWars15bGangWarsActiveE], al
mov dword ptr ds:[_ZN9CGangWars5StateE], eax
mov dword ptr ds:[_ZN9CGangWars6State2E], eax
mov dword ptr ds:[_ZN9CGangWars11ProvocationE], eax
mov dword ptr ds:[_ZN9CGangWars16NumSpecificZonesE], eax
mov byte ptr ds:[GW_WasOnMission], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
