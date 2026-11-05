.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_858cf4:byte
extern unk_9690d0:byte
public sub_849860
.text segment byte public use32 'CODE'
sub_849860:
fld dword ptr ds:[unk_858cf4]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_9690d0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
