.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d47c:byte
extern unk_c1708c:byte
public sub_851d10
.text segment byte public use32 'CODE'
sub_851d10:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86d47c]
fstp dword ptr ds:[unk_c1708c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
