.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c88734:byte
extern unk_c88738:byte
public sub_8558e0
.text segment byte public use32 'CODE'
sub_8558e0:
fld dword ptr ds:[unk_c88734]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c88738]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
