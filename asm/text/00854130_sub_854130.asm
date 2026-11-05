.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8722e4:byte
extern unk_c2b95c:byte
public sub_854130
.text segment byte public use32 'CODE'
sub_854130:
fld dword ptr ds:[unk_8722e4]
fmul dword ptr ds:[unk_8722e4]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c2b95c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
