.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872b64:byte
extern unk_c888bc:byte
public sub_855940
.text segment byte public use32 'CODE'
sub_855940:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872b64]
fstp dword ptr ds:[unk_c888bc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
