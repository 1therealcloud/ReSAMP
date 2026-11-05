.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_87127c:byte
extern unk_c1c81c:byte
public sub_853620
.text segment byte public use32 'CODE'
sub_853620:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_87127c]
fstp dword ptr ds:[unk_c1c81c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
