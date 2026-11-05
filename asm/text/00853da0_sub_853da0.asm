.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_871d90:byte
extern unk_c1cc70:byte
public sub_853da0
.text segment byte public use32 'CODE'
sub_853da0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_871d90]
fstp dword ptr ds:[unk_c1cc70]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
