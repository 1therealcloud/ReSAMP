.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8718fc:byte
extern unk_c1cae8:byte
public sub_853a40
.text segment byte public use32 'CODE'
sub_853a40:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_8718fc]
fstp dword ptr ds:[unk_c1cae8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
