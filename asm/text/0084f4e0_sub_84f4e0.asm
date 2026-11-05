.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_866d20:byte
extern unk_baf624:byte
public sub_84f4e0
.text segment byte public use32 'CODE'
sub_84f4e0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_866d20]
fstp dword ptr ds:[unk_baf624]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
