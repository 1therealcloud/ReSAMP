.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d08c:byte
extern unk_c0bc24:byte
public sub_8517d0
.text segment byte public use32 'CODE'
sub_8517d0:
fld dword ptr ds:[unk_86d08c]
fmul dword ptr ds:[unk_86d08c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c0bc24]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
