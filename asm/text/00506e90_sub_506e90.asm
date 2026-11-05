.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern dummy_4D8E40:near
public sub_506e90
.text segment byte public use32 'CODE'
sub_506e90:
mov ecx, offset AEAudioHardware
jmp near ptr dummy_4D8E40
db 090h,090h,090h,090h,090h,090h
.text ends
end
