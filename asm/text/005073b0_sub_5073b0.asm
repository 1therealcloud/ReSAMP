.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAudioManager__playEventAudioAtEntity:near
public sub_5073b0
.text segment byte public use32 'CODE'
sub_5073b0:
add ecx, 02A0h
jmp near ptr CAudioManager__playEventAudioAtEntity
db 090h,090h,090h,090h,090h
.text ends
end
