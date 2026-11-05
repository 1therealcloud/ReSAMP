.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85c6e4:byte
extern unk_b4ea24:byte
public sub_84bf90
.text segment byte public use32 'CODE'
sub_84bf90:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85c6e4]
fstp dword ptr ds:[unk_b4ea24]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
