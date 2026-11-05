.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8722e4:byte
extern unk_c2b954:byte
public sub_8540f0
.text segment byte public use32 'CODE'
sub_8540f0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_8722e4]
fstp dword ptr ds:[unk_c2b954]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
