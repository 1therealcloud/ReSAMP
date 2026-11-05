.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86cf10:byte
extern unk_c0b1dc:byte
public sub_851620
.text segment byte public use32 'CODE'
sub_851620:
fld dword ptr ds:[unk_86cf10]
fmul dword ptr ds:[unk_86cf10]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c0b1dc]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
