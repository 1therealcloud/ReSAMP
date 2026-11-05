.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK16CEventSoundQuiet27CanBeInterruptedBySameEventEv
.text segment byte public use32 'CODE'
_ZNK16CEventSoundQuiet27CanBeInterruptedBySameEventEv:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
