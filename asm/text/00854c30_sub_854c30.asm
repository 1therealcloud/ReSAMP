.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c6aa90:byte
extern unk_c6aa94:byte
public sub_854c30
.text segment byte public use32 'CODE'
sub_854c30:
fld dword ptr ds:[unk_c6aa90]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c6aa94]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
