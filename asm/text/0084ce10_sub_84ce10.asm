.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_860ae8:byte
extern unk_b6ba1c:byte
public sub_84ce10
.text segment byte public use32 'CODE'
sub_84ce10:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_860ae8]
fstp dword ptr ds:[unk_b6ba1c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
