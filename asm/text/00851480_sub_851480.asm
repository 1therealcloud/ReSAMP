.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86c8b0:byte
extern unk_c0b048:byte
public sub_851480
.text segment byte public use32 'CODE'
sub_851480:
fld dword ptr ds:[unk_86c8b0]
fmul dword ptr ds:[unk_86c8b0]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c0b048]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
