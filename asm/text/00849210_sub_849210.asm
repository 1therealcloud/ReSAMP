.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_858b94:byte
extern unk_965568:byte
public sub_849210
.text segment byte public use32 'CODE'
sub_849210:
fld dword ptr ds:[unk_858b94]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_965568]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
