.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_866f3c:byte
extern unk_bb4a74:byte
public sub_84fc20
.text segment byte public use32 'CODE'
sub_84fc20:
fld dword ptr ds:[unk_866f3c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_bb4a74]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
