.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b6bb0c:byte
extern unk_b6bb10:byte
public sub_84d490
.text segment byte public use32 'CODE'
sub_84d490:
fld dword ptr ds:[unk_b6bb0c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b6bb10]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
