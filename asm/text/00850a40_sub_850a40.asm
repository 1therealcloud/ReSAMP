.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c09188:byte
extern unk_c0918c:byte
public sub_850a40
.text segment byte public use32 'CODE'
sub_850a40:
fld dword ptr ds:[unk_c09188]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c0918c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
