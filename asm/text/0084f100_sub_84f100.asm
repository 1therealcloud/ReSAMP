.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_866ba8:byte
extern unk_bab1e4:byte
public sub_84f100
.text segment byte public use32 'CODE'
sub_84f100:
fld dword ptr ds:[unk_866ba8]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_bab1e4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
