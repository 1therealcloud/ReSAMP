.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_8717c8:byte
extern unk_c1cac0:byte
public sub_853960
.text segment byte public use32 'CODE'
sub_853960:
fld dword ptr ds:[unk_8717c8]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c1cac0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
