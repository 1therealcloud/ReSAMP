.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b4e760:byte
extern unk_b4e764:byte
public sub_84be90
.text segment byte public use32 'CODE'
sub_84be90:
fld dword ptr ds:[unk_b4e760]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b4e764]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
