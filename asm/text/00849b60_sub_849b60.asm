.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_859530:byte
extern unk_96a7e4:byte
public sub_849b60
.text segment byte public use32 'CODE'
sub_849b60:
fld dword ptr ds:[unk_859530]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_96a7e4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
