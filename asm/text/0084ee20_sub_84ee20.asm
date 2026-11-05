.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_8651b0:byte
extern unk_ba6740:byte
public sub_84ee20
.text segment byte public use32 'CODE'
sub_84ee20:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_8651b0]
fstp dword ptr ds:[unk_ba6740]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
