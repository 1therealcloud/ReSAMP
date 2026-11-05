.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c18ca8:byte
extern unk_c18cac:byte
public sub_8524c0
.text segment byte public use32 'CODE'
sub_8524c0:
fld dword ptr ds:[unk_c18ca8]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c18cac]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
