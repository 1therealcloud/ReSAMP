.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_858c3c:byte
extern unk_969000:byte
public sub_849620
.text segment byte public use32 'CODE'
sub_849620:
fld dword ptr ds:[unk_858c3c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_969000]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
