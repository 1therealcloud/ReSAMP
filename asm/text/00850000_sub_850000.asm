.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_bc4014:byte
extern unk_bc4018:byte
public sub_850000
.text segment byte public use32 'CODE'
sub_850000:
fld dword ptr ds:[unk_bc4014]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_bc4018]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
