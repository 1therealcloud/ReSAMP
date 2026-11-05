.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_871fe0:byte
extern unk_c1df18:byte
public sub_853e50
.text segment byte public use32 'CODE'
sub_853e50:
fld dword ptr ds:[unk_871fe0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c1df18]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
