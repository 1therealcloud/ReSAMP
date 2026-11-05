.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c170ac:byte
extern unk_c170b0:byte
public sub_851e30
.text segment byte public use32 'CODE'
sub_851e30:
fld dword ptr ds:[unk_c170ac]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c170b0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
