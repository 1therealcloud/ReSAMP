.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872ae8:byte
extern unk_c8801c:byte
public sub_8556c0
.text segment byte public use32 'CODE'
sub_8556c0:
fld dword ptr ds:[unk_872ae8]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c8801c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
