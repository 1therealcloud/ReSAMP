.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85aac4:byte
extern unk_a9afa0:byte
public sub_84b970
.text segment byte public use32 'CODE'
sub_84b970:
fld dword ptr ds:[unk_85aac4]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_a9afa0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
