.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8ae600:byte
extern unk_8ae604:byte
extern unk_b613ac:byte
public sub_84c7c0
.text segment byte public use32 'CODE'
sub_84c7c0:
fld dword ptr ds:[unk_8ae604]
fsub dword ptr ds:[unk_8ae600]
fstp dword ptr ds:[unk_b613ac]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
