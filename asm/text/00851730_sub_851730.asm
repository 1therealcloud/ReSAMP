.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c0bbfc:byte
extern unk_c0bc00:byte
public sub_851730
.text segment byte public use32 'CODE'
sub_851730:
fld dword ptr ds:[unk_c0bbfc]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c0bc00]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
