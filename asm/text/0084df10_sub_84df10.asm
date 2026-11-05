.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b72934:byte
extern unk_b72938:byte
public sub_84df10
.text segment byte public use32 'CODE'
sub_84df10:
fld dword ptr ds:[unk_b72934]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b72938]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
