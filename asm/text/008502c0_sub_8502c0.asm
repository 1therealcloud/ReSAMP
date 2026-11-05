.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86a410:byte
extern unk_bd00fc:byte
public sub_8502c0
.text segment byte public use32 'CODE'
sub_8502c0:
fld dword ptr ds:[unk_86a410]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_bd00fc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
