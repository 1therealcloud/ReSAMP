.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_866f44:byte
extern unk_bb4a88:byte
public sub_84fcc0
.text segment byte public use32 'CODE'
sub_84fcc0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_866f44]
fstp dword ptr ds:[unk_bb4a88]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
