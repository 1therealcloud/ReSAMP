.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_870390:byte
extern unk_c18f80:byte
public sub_852950
.text segment byte public use32 'CODE'
sub_852950:
fld dword ptr ds:[unk_870390]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c18f80]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
