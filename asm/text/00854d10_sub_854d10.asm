.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c6e99c:byte
extern unk_c6e9a0:byte
public sub_854d10
.text segment byte public use32 'CODE'
sub_854d10:
fld dword ptr ds:[unk_c6e99c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c6e9a0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
