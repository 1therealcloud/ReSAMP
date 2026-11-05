.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86b964:byte
extern unk_c02b9c:byte
public sub_850620
.text segment byte public use32 'CODE'
sub_850620:
fld dword ptr ds:[unk_86b964]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c02b9c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
