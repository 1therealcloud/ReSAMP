.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_8725f8:byte
extern unk_c3f0d8:byte
public sub_854730
.text segment byte public use32 'CODE'
sub_854730:
fld dword ptr ds:[unk_8725f8]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c3f0d8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
