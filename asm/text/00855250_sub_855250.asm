.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_8729b0:byte
extern unk_c7c72c:byte
public sub_855250
.text segment byte public use32 'CODE'
sub_855250:
fld dword ptr ds:[unk_8729b0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c7c72c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
