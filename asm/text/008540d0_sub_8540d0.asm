.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_8722dc:byte
extern unk_c2b950:byte
public sub_8540d0
.text segment byte public use32 'CODE'
sub_8540d0:
fld dword ptr ds:[unk_8722dc]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c2b950]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
