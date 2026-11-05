.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_870e14:byte
extern unk_c1a300:byte
public sub_853180
.text segment byte public use32 'CODE'
sub_853180:
fld dword ptr ds:[unk_870e14]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c1a300]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
