.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872980:byte
extern unk_c785f8:byte
public sub_855030
.text segment byte public use32 'CODE'
sub_855030:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872980]
fstp dword ptr ds:[unk_c785f8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
