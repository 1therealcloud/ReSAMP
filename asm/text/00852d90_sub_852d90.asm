.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_870a58:byte
extern unk_c196b8:byte
public sub_852d90
.text segment byte public use32 'CODE'
sub_852d90:
fld dword ptr ds:[unk_870a58]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c196b8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
