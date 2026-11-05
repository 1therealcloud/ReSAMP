.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d20c:byte
extern unk_c0e980:byte
public sub_851850
.text segment byte public use32 'CODE'
sub_851850:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86d20c]
fstp dword ptr ds:[unk_c0e980]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
