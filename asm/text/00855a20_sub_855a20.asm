.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872be4:byte
extern unk_c89194:byte
public sub_855a20
.text segment byte public use32 'CODE'
sub_855a20:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872be4]
fstp dword ptr ds:[unk_c89194]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
