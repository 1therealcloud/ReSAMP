.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872ac4:byte
extern unk_c88000:byte
public sub_8556a0
.text segment byte public use32 'CODE'
sub_8556a0:
fld dword ptr ds:[unk_872ac4]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c88000]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
