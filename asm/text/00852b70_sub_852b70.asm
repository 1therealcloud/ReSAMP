.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_87065c:byte
extern unk_c19650:byte
public sub_852b70
.text segment byte public use32 'CODE'
sub_852b70:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_87065c]
fstp dword ptr ds:[unk_c19650]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
