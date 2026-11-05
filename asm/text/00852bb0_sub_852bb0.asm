.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_87065c:byte
extern unk_c19658:byte
public sub_852bb0
.text segment byte public use32 'CODE'
sub_852bb0:
fld dword ptr ds:[unk_87065c]
fmul dword ptr ds:[unk_87065c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c19658]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
