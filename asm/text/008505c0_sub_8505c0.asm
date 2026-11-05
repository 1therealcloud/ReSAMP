.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86b960:byte
extern unk_c02b90:byte
public sub_8505c0
.text segment byte public use32 'CODE'
sub_8505c0:
fld dword ptr ds:[unk_86b960]
fmul dword ptr ds:[unk_86b960]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c02b90]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
