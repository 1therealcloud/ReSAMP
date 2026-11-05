.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_870c10:byte
extern unk_c196d0:byte
public sub_852e50
.text segment byte public use32 'CODE'
sub_852e50:
fld dword ptr ds:[unk_870c10]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c196d0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
