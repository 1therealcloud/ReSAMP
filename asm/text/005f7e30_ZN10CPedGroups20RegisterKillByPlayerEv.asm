.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups19ms_iNoOfPlayerKillsE:byte
extern _ZN10CPedGroups22ms_bIsPlayerOnAMissionE:byte
public _ZN10CPedGroups20RegisterKillByPlayerEv
public loc_5f7e3f
.text segment byte public use32 'CODE'
_ZN10CPedGroups20RegisterKillByPlayerEv:
mov al, byte ptr ds:[_ZN10CPedGroups22ms_bIsPlayerOnAMissionE]
test al, al
je short loc_5f7e3f
inc dword ptr ds:[_ZN10CPedGroups19ms_iNoOfPlayerKillsE]
loc_5f7e3f:
ret
.text ends
end
