.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872ea4:byte
extern unk_c8cdd0:byte
public sub_855e40
.text segment byte public use32 'CODE'
sub_855e40:
fld dword ptr ds:[unk_872ea4]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c8cdd0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
