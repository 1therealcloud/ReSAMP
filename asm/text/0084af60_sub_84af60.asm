.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85a0c4:byte
extern unk_a957c4:byte
public sub_84af60
.text segment byte public use32 'CODE'
sub_84af60:
fld dword ptr ds:[unk_85a0c4]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_a957c4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
