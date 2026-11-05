.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d050:byte
extern unk_c0bbfc:byte
public sub_851710
.text segment byte public use32 'CODE'
sub_851710:
fld dword ptr ds:[unk_86d050]
fmul dword ptr ds:[unk_86d050]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c0bbfc]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
