.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_870dfc:byte
extern unk_c19784:byte
public sub_852ff0
.text segment byte public use32 'CODE'
sub_852ff0:
fld dword ptr ds:[unk_870dfc]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c19784]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
