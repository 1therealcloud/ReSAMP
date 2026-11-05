.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c1a564:byte
extern unk_c1a568:byte
public sub_853320
.text segment byte public use32 'CODE'
sub_853320:
fld dword ptr ds:[unk_c1a564]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c1a568]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
