.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870e10:byte
extern unk_c197b4:byte
public sub_8530d0
.text segment byte public use32 'CODE'
sub_8530d0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_870e10]
fstp dword ptr ds:[unk_c197b4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
