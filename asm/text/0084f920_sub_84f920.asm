.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_866da8:byte
extern unk_bb4208:byte
public sub_84f920
.text segment byte public use32 'CODE'
sub_84f920:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_866da8]
fstp dword ptr ds:[unk_bb4208]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
