.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern dummy_4D95B0:near
public _sub_506E70
.text segment byte public use32 'CODE'
_sub_506E70:
mov ecx, offset AEAudioHardware
jmp near ptr dummy_4D95B0
db 090h,090h,090h,090h,090h,090h
.text ends
end
