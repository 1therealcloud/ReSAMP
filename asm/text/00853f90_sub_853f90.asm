.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_871ff4:byte
extern unk_c22900:byte
public sub_853f90
.text segment byte public use32 'CODE'
sub_853f90:
fld dword ptr ds:[unk_871ff4]
fmul dword ptr ds:[unk_871ff4]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c22900]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
