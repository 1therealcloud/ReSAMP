.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_872830:byte
extern unk_c6aa8c:byte
public sub_854bf0
.text segment byte public use32 'CODE'
sub_854bf0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_872830]
fstp dword ptr ds:[unk_c6aa8c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
