.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_8717d0:byte
extern unk_c1cad4:byte
public sub_853a00
.text segment byte public use32 'CODE'
sub_853a00:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_8717d0]
fstp dword ptr ds:[unk_c1cad4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
