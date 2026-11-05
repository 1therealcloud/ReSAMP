.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_87289c:byte
extern unk_c71a58:byte
public sub_854d80
.text segment byte public use32 'CODE'
sub_854d80:
fld dword ptr ds:[unk_87289c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c71a58]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
