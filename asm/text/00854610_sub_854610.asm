.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872520:byte
extern unk_c3e03c:byte
public sub_854610
.text segment byte public use32 'CODE'
sub_854610:
fld dword ptr ds:[unk_872520]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c3e03c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
