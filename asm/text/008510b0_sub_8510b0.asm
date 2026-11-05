.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c098a8:byte
extern unk_c098ac:byte
public sub_8510b0
.text segment byte public use32 'CODE'
sub_8510b0:
fld dword ptr ds:[unk_c098a8]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c098ac]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
