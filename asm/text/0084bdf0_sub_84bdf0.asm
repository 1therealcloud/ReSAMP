.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85c5bc:byte
extern unk_b4e6d4:byte
public sub_84bdf0
.text segment byte public use32 'CODE'
sub_84bdf0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85c5bc]
fstp dword ptr ds:[unk_b4e6d4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
