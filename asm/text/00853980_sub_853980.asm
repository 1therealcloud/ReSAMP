.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8717d0:byte
extern unk_c1cac4:byte
public sub_853980
.text segment byte public use32 'CODE'
sub_853980:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_8717d0]
fstp dword ptr ds:[unk_c1cac4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
