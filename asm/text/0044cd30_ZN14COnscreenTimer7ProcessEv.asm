.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19COnscreenTimerEntry7ProcessEv:near
extern _ZN7CReplay4ModeE:byte
public _ZN14COnscreenTimer7ProcessEv
public loc_44cd48
.text segment byte public use32 'CODE'
_ZN14COnscreenTimer7ProcessEv:
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je short loc_44cd48
mov al, byte ptr [ecx + 0151h]
test al, al
jne short loc_44cd48
jmp near ptr _ZN19COnscreenTimerEntry7ProcessEv
loc_44cd48:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
