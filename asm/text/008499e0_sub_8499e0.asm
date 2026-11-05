.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_8594a0:byte
extern unk_969a24:byte
public sub_8499e0
.text segment byte public use32 'CODE'
sub_8499e0:
fld dword ptr ds:[unk_8594a0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_969a24]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
