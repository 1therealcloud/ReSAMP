.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85907c:byte
extern unk_969198:byte
public sub_849940
.text segment byte public use32 'CODE'
sub_849940:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85907c]
fstp dword ptr ds:[unk_969198]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
