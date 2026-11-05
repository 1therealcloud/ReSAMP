.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d2d4:byte
extern unk_c16f0c:byte
public sub_851bd0
.text segment byte public use32 'CODE'
sub_851bd0:
fld dword ptr ds:[unk_86d2d4]
fmul dword ptr ds:[unk_86d2d4]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c16f0c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
