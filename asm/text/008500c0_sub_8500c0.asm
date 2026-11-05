.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_868a58:byte
extern unk_bc4068:byte
public sub_8500c0
.text segment byte public use32 'CODE'
sub_8500c0:
fld dword ptr ds:[unk_868a58]
fmul dword ptr ds:[unk_868a58]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_bc4068]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
