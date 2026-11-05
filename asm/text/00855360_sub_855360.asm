.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872a1c:byte
extern unk_c80724:byte
public sub_855360
.text segment byte public use32 'CODE'
sub_855360:
fld dword ptr ds:[unk_872a1c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c80724]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
