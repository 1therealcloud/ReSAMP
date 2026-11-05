.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86cf04:byte
extern unk_c0b1c4:byte
public sub_851560
.text segment byte public use32 'CODE'
sub_851560:
fld dword ptr ds:[unk_86cf04]
fmul dword ptr ds:[unk_86cf04]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c0b1c4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
