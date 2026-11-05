.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d218:byte
extern unk_c0fcc4:byte
public sub_851910
.text segment byte public use32 'CODE'
sub_851910:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86d218]
fstp dword ptr ds:[unk_c0fcc4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
