.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85aa98:byte
extern unk_a9af54:byte
public sub_84b730
.text segment byte public use32 'CODE'
sub_84b730:
fld dword ptr ds:[unk_85aa98]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_a9af54]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
