.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c19778:byte
extern unk_c1977c:byte
public sub_852fb0
.text segment byte public use32 'CODE'
sub_852fb0:
fld dword ptr ds:[unk_c19778]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c1977c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
