.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4f3d10:near
extern unk_887d74:byte
public sub_8211f2
.text segment byte public use32 'CODE'
sub_8211f2:
mov dword ptr [ecx], offset unk_887d74
jmp near ptr sub_4f3d10
.text ends
end
