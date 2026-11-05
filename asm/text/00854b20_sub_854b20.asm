.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c6a188:byte
extern unk_c6a18c:byte
public sub_854b20
.text segment byte public use32 'CODE'
sub_854b20:
fld dword ptr ds:[unk_c6a188]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c6a18c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
