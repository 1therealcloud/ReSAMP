.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN20CAERadioTrackManager24GetCurrentRadioStationIDEv
public loc_4e83fc
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager24GetCurrentRadioStationIDEv:
mov al, byte ptr [ecx + 0E9h]
cmp al, 0FFh
jne short loc_4e83fc
mov al, 0Dh
loc_4e83fc:
ret
db 090h,090h,090h
.text ends
end
