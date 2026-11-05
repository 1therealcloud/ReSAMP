.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86f824:byte
extern unk_c18d10:byte
public sub_8526e0
.text segment byte public use32 'CODE'
sub_8526e0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86f824]
fstp dword ptr ds:[unk_c18d10]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
