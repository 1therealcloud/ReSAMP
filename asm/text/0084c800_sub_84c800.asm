.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8ae610:byte
extern unk_8ae614:byte
extern unk_b613b4:byte
public sub_84c800
.text segment byte public use32 'CODE'
sub_84c800:
fld dword ptr ds:[unk_8ae614]
fsub dword ptr ds:[unk_8ae610]
fstp dword ptr ds:[unk_b613b4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
