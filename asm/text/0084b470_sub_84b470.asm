.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85a5b4:byte
extern unk_a9ad9c:byte
public sub_84b470
.text segment byte public use32 'CODE'
sub_84b470:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85a5b4]
fstp dword ptr ds:[unk_a9ad9c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
