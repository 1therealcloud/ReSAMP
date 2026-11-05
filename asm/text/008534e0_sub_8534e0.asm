.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870fc8:byte
extern unk_c1bfe8:byte
public sub_8534e0
.text segment byte public use32 'CODE'
sub_8534e0:
fld dword ptr ds:[unk_870fc8]
fmul dword ptr ds:[unk_870fc8]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c1bfe8]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
