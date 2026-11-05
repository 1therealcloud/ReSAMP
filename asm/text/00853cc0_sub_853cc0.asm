.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c1cb4c:byte
extern unk_c1cb50:byte
public sub_853cc0
.text segment byte public use32 'CODE'
sub_853cc0:
fld dword ptr ds:[unk_c1cb4c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c1cb50]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
