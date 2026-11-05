.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872344:byte
extern unk_c2b9ac:byte
public sub_854310
.text segment byte public use32 'CODE'
sub_854310:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872344]
fstp dword ptr ds:[unk_c2b9ac]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
