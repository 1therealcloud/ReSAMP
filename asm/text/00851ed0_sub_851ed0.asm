.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d500:byte
extern unk_c170c4:byte
public sub_851ed0
.text segment byte public use32 'CODE'
sub_851ed0:
fld dword ptr ds:[unk_86d500]
fmul dword ptr ds:[unk_86d500]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c170c4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
