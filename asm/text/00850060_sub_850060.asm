.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_868a50:byte
extern unk_bc405c:byte
public sub_850060
.text segment byte public use32 'CODE'
sub_850060:
fld dword ptr ds:[unk_868a50]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_bc405c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
