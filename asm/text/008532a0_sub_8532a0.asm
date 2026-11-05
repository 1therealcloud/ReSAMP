.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_870e24:byte
extern unk_c1a558:byte
public sub_8532a0
.text segment byte public use32 'CODE'
sub_8532a0:
fld dword ptr ds:[unk_870e24]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c1a558]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
