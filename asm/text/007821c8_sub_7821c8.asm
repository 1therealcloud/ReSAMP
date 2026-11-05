.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781ed0:near
extern unk_87ae90:byte
public sub_7821c8
.text segment byte public use32 'CODE'
sub_7821c8:
mov dword ptr [ecx], offset unk_87ae90
jmp near ptr sub_781ed0
.text ends
end
