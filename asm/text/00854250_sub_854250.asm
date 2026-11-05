.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_8722f8:byte
extern unk_c2b990:byte
public sub_854250
.text segment byte public use32 'CODE'
sub_854250:
fld dword ptr ds:[unk_8722f8]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c2b990]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
