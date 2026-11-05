.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872628:byte
extern unk_c402ec:byte
public sub_854770
.text segment byte public use32 'CODE'
sub_854770:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872628]
fstp dword ptr ds:[unk_c402ec]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
