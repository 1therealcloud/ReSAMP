.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c02ba8:byte
extern unk_c02bac:byte
public sub_8506a0
.text segment byte public use32 'CODE'
sub_8506a0:
fld dword ptr ds:[unk_c02ba8]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c02bac]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
