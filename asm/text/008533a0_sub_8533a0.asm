.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_870f4c:byte
extern unk_c1b328:byte
public sub_8533a0
.text segment byte public use32 'CODE'
sub_8533a0:
fld dword ptr ds:[unk_870f4c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c1b328]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
