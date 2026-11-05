.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_868b30:byte
extern unk_bc40c0:byte
public sub_850160
.text segment byte public use32 'CODE'
sub_850160:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_868b30]
fstp dword ptr ds:[unk_bc40c0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
