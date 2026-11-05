.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872b54:byte
extern unk_c8872c:byte
public sub_855880
.text segment byte public use32 'CODE'
sub_855880:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872b54]
fstp dword ptr ds:[unk_c8872c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
