.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_874748:byte
extern unk_c9211c:byte
public sub_855f00
.text segment byte public use32 'CODE'
sub_855f00:
fld dword ptr ds:[unk_874748]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c9211c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
