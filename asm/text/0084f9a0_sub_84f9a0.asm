.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_866e50:byte
extern unk_bb421c:byte
public sub_84f9a0
.text segment byte public use32 'CODE'
sub_84f9a0:
fld dword ptr ds:[unk_866e50]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_bb421c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
