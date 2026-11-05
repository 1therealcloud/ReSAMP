.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_866e68:byte
extern unk_bb4a40:byte
public sub_84faa0
.text segment byte public use32 'CODE'
sub_84faa0:
fld dword ptr ds:[unk_866e68]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_bb4a40]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
