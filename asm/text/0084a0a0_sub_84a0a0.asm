.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_859acc:byte
extern unk_977ba0:byte
public sub_84a0a0
.text segment byte public use32 'CODE'
sub_84a0a0:
fld dword ptr ds:[unk_859acc]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_977ba0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
