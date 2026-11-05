.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_858b84:byte
extern unk_965550:byte
public sub_8491f0
.text segment byte public use32 'CODE'
sub_8491f0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_858b84]
fstp dword ptr ds:[unk_965550]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
