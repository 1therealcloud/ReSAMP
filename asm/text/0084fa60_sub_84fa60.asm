.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_866e5c:byte
extern unk_bb423c:byte
public sub_84fa60
.text segment byte public use32 'CODE'
sub_84fa60:
fld dword ptr ds:[unk_866e5c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_bb423c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
