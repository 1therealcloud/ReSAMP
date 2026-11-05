.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872628:byte
extern unk_c402f4:byte
public sub_8547b0
.text segment byte public use32 'CODE'
sub_8547b0:
fld dword ptr ds:[unk_872628]
fmul dword ptr ds:[unk_872628]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c402f4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
