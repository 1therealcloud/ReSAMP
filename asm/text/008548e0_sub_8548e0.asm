.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_87266c:byte
extern unk_c4033c:byte
public sub_8548e0
.text segment byte public use32 'CODE'
sub_8548e0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_87266c]
fstp dword ptr ds:[unk_c4033c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
