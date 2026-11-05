.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_a430a4:byte
extern unk_a430a8:byte
public sub_84a500
.text segment byte public use32 'CODE'
sub_84a500:
fld dword ptr ds:[unk_a430a4]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_a430a8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
