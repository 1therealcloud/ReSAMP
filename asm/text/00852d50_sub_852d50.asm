.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c196ac:byte
extern unk_c196b0:byte
public sub_852d50
.text segment byte public use32 'CODE'
sub_852d50:
fld dword ptr ds:[unk_c196ac]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c196b0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
