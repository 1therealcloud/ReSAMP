.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85f1d4:byte
extern unk_b613a0:byte
public sub_84c760
.text segment byte public use32 'CODE'
sub_84c760:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85f1d4]
fstp dword ptr ds:[unk_b613a0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
