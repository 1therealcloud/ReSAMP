.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872758:byte
extern unk_c6a180:byte
public sub_854ac0
.text segment byte public use32 'CODE'
sub_854ac0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872758]
fstp dword ptr ds:[unk_c6a180]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
