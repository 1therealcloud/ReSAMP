.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_87282c:byte
extern unk_c6aa84:byte
public sub_854bb0
.text segment byte public use32 'CODE'
sub_854bb0:
fld dword ptr ds:[unk_87282c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c6aa84]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
