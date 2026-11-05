.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_871d88:byte
extern unk_c1cc5c:byte
public sub_853d00
.text segment byte public use32 'CODE'
sub_853d00:
fld dword ptr ds:[unk_871d88]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c1cc5c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
