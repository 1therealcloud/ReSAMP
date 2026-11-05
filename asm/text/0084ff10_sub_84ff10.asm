.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_867188:byte
extern unk_bc1c74:byte
public sub_84ff10
.text segment byte public use32 'CODE'
sub_84ff10:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_867188]
fstp dword ptr ds:[unk_bc1c74]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
