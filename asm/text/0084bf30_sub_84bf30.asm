.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_85c6e0:byte
extern unk_b4ea18:byte
public sub_84bf30
.text segment byte public use32 'CODE'
sub_84bf30:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_85c6e0]
fstp dword ptr ds:[unk_b4ea18]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
