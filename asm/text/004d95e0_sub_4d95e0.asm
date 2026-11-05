.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _isCurrentAudioStreamAvailable:near
public sub_4d95e0
.text segment byte public use32 'CODE'
sub_4d95e0:
mov ecx, dword ptr [ecx + 0D9Ch]
jmp near ptr _isCurrentAudioStreamAvailable
db 090h,090h,090h,090h,090h
.text ends
end
