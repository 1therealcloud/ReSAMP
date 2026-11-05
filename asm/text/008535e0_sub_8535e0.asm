.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_87127c:byte
extern unk_c1c814:byte
public sub_8535e0
.text segment byte public use32 'CODE'
sub_8535e0:
fld dword ptr ds:[unk_87127c]
fmul dword ptr ds:[unk_87127c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c1c814]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
