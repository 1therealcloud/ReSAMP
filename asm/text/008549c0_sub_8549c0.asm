.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_87267c:byte
extern unk_c4041c:byte
public sub_8549c0
.text segment byte public use32 'CODE'
sub_8549c0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_87267c]
fstp dword ptr ds:[unk_c4041c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
