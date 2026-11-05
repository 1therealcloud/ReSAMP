.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85a9f8:byte
extern unk_a9af3c:byte
public sub_84b670
.text segment byte public use32 'CODE'
sub_84b670:
fld dword ptr ds:[unk_85a9f8]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_a9af3c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
