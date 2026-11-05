.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_8594f4:byte
extern unk_96a708:byte
public sub_849aa0
.text segment byte public use32 'CODE'
sub_849aa0:
fld dword ptr ds:[unk_8594f4]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_96a708]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
