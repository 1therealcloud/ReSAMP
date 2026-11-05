.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d2c4:byte
extern unk_c1543c:byte
public sub_851af0
.text segment byte public use32 'CODE'
sub_851af0:
fld dword ptr ds:[unk_86d2c4]
fmul dword ptr ds:[unk_86d2c4]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c1543c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
