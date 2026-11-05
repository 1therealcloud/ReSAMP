.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b61cec:byte
extern unk_b61cf0:byte
public sub_84ca50
.text segment byte public use32 'CODE'
sub_84ca50:
fld dword ptr ds:[unk_b61cec]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b61cf0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
