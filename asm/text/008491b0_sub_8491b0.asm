.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858b84:byte
extern unk_965548:byte
public sub_8491b0
.text segment byte public use32 'CODE'
sub_8491b0:
fld dword ptr ds:[unk_858b84]
fmul dword ptr ds:[unk_858b84]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_965548]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
