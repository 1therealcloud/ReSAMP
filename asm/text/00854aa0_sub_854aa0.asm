.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872750:byte
extern unk_c6a17c:byte
public sub_854aa0
.text segment byte public use32 'CODE'
sub_854aa0:
fld dword ptr ds:[unk_872750]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c6a17c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
