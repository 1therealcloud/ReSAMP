.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_866da4:byte
extern unk_bb4200:byte
public sub_84f8e0
.text segment byte public use32 'CODE'
sub_84f8e0:
fld dword ptr ds:[unk_866da4]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_bb4200]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
