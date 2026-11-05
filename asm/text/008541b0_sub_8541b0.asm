.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8722f4:byte
extern unk_c2b97c:byte
public sub_8541b0
.text segment byte public use32 'CODE'
sub_8541b0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_8722f4]
fstp dword ptr ds:[unk_c2b97c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
