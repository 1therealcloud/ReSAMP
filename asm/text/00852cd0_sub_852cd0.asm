.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_870970:byte
extern unk_c196a0:byte
public sub_852cd0
.text segment byte public use32 'CODE'
sub_852cd0:
fld dword ptr ds:[unk_870970]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c196a0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
