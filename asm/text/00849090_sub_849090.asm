.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_858b04:byte
extern unk_9654d8:byte
public sub_849090
.text segment byte public use32 'CODE'
sub_849090:
fld dword ptr ds:[unk_858b04]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_9654d8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
