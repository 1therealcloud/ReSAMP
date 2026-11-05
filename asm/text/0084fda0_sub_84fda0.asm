.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_866fe4:byte
extern unk_bb7cac:byte
public sub_84fda0
.text segment byte public use32 'CODE'
sub_84fda0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_866fe4]
fstp dword ptr ds:[unk_bb7cac]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
