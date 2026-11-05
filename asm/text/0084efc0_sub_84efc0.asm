.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_8665b8:byte
extern unk_ba82f8:byte
public sub_84efc0
.text segment byte public use32 'CODE'
sub_84efc0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_8665b8]
fstp dword ptr ds:[unk_ba82f8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
