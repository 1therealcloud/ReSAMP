.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTheZones13ZonesRevealedE:byte
extern _ZN9CTheZones30GetCurrentZoneLockedOrUnlockedEff:near
extern unk_ba67a1:byte
extern unk_ba86f8:byte
extern unk_ba86fc:byte
extern unk_ba8715:byte
public _ZN6CRadar23HasThisBlipBeenRevealedEi
public loc_583b30
.text segment byte public use32 'CODE'
_ZN6CRadar23HasThisBlipBeenRevealedEi:
mov al, byte ptr ds:[unk_ba67a1]
test al, al
je short loc_583b30
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*4]
shl eax, 3
test byte ptr [eax + unk_ba8715], 4
je short loc_583b30
cmp dword ptr ds:[_ZN9CTheZones13ZonesRevealedE], 050h
jae short loc_583b30
mov ecx, dword ptr [eax + unk_ba86fc]
mov edx, dword ptr [eax + unk_ba86f8]
push ecx
push edx
call near ptr _ZN9CTheZones30GetCurrentZoneLockedOrUnlockedEff
add esp, 8
test al, al
jne short loc_583b30
ret
loc_583b30:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
