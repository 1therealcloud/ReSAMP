.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern sub_4d95f0:near
public CAudio__PauseAllSounds
.text segment byte public use32 'CODE'
CAudio__PauseAllSounds:
mov ecx, offset AEAudioHardware
jmp near ptr sub_4d95f0
db 090h,090h,090h,090h,090h,090h
.text ends
end
