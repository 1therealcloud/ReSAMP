.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870868:byte
extern unk_c1968c:byte
public sub_852c30
.text segment byte public use32 'CODE'
sub_852c30:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_870868]
fstp dword ptr ds:[unk_c1968c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
