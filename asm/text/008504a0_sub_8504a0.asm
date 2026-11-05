.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86ab90:byte
extern unk_bd013c:byte
public sub_8504a0
.text segment byte public use32 'CODE'
sub_8504a0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86ab90]
fstp dword ptr ds:[unk_bd013c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
