.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c1cc68:byte
extern unk_c1cc6c:byte
public sub_853d80
.text segment byte public use32 'CODE'
sub_853d80:
fld dword ptr ds:[unk_c1cc68]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c1cc6c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
