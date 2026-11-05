.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c92128:byte
extern unk_c9212c:byte
public sub_855f80
.text segment byte public use32 'CODE'
sub_855f80:
fld dword ptr ds:[unk_c92128]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c9212c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
