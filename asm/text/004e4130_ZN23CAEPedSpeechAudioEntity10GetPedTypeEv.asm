.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN23CAEPedSpeechAudioEntity10GetPedTypeEv
public loc_4e4145
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity10GetPedTypeEv:
mov al, byte ptr [ecx + 090h]
test al, al
mov ax, 0FFFFh
je short loc_4e4145
mov ax, word ptr [ecx + 092h]
loc_4e4145:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
