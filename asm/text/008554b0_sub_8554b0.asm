.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872a70:byte
extern unk_c81350:byte
public sub_8554b0
.text segment byte public use32 'CODE'
sub_8554b0:
fld dword ptr ds:[unk_872a70]
fmul dword ptr ds:[unk_872a70]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c81350]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
