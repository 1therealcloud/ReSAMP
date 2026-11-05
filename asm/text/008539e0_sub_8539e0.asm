.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c1cacc:byte
extern unk_c1cad0:byte
public sub_8539e0
.text segment byte public use32 'CODE'
sub_8539e0:
fld dword ptr ds:[unk_c1cacc]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c1cad0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
