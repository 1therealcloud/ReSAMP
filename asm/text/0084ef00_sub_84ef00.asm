.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_865594:byte
extern unk_ba82d4:byte
public sub_84ef00
.text segment byte public use32 'CODE'
sub_84ef00:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_865594]
fstp dword ptr ds:[unk_ba82d4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
