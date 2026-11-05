.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_8725b4:byte
extern unk_c3f038:byte
public sub_8546f0
.text segment byte public use32 'CODE'
sub_8546f0:
fld dword ptr ds:[unk_8725b4]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c3f038]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
