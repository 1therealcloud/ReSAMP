.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870d28:byte
extern unk_c19770:byte
public sub_852f50
.text segment byte public use32 'CODE'
sub_852f50:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_870d28]
fstp dword ptr ds:[unk_c19770]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
