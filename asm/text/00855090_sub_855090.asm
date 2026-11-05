.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c78600:byte
extern unk_c78604:byte
public sub_855090
.text segment byte public use32 'CODE'
sub_855090:
fld dword ptr ds:[unk_c78600]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c78604]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
