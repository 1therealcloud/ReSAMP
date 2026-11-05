.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_860ae8:byte
extern unk_b6ba14:byte
public sub_84cdd0
.text segment byte public use32 'CODE'
sub_84cdd0:
fld dword ptr ds:[unk_860ae8]
fmul dword ptr ds:[unk_860ae8]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b6ba14]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
