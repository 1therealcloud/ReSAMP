.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_868b3c:byte
extern unk_bd00ec:byte
public sub_850260
.text segment byte public use32 'CODE'
sub_850260:
fld dword ptr ds:[unk_868b3c]
fmul dword ptr ds:[unk_868b3c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_bd00ec]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
