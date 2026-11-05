.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_870654:byte
extern unk_c1964c:byte
public sub_852b50
.text segment byte public use32 'CODE'
sub_852b50:
fld dword ptr ds:[unk_870654]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c1964c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
