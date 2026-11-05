.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngineD2Ev:near
public sub_8563a0
.text segment byte public use32 'CODE'
sub_8563a0:
mov ecx, offset AudioEngine
jmp near ptr _ZN12CAudioEngineD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
