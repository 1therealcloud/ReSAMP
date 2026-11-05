.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8594a8:byte
extern unk_969a30:byte
public sub_849a40
.text segment byte public use32 'CODE'
sub_849a40:
fld dword ptr ds:[unk_8594a8]
fmul dword ptr ds:[unk_8594a8]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_969a30]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
