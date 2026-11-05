.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_871d8c:byte
extern unk_c1cc64:byte
public sub_853d40
.text segment byte public use32 'CODE'
sub_853d40:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_871d8c]
fstp dword ptr ds:[unk_c1cc64]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
