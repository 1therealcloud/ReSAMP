.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_866964:byte
extern unk_ba86d0:byte
public sub_84f080
.text segment byte public use32 'CODE'
sub_84f080:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_866964]
fstp dword ptr ds:[unk_ba86d0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
