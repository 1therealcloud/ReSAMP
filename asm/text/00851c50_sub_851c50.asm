.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d2e0:byte
extern unk_c17020:byte
public sub_851c50
.text segment byte public use32 'CODE'
sub_851c50:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86d2e0]
fstp dword ptr ds:[unk_c17020]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
