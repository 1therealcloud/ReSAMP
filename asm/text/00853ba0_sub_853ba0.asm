.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_871c04:byte
extern unk_c1cb18:byte
public sub_853ba0
.text segment byte public use32 'CODE'
sub_853ba0:
fld dword ptr ds:[unk_871c04]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c1cb18]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
