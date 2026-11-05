.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86387c:byte
extern unk_b717d8:byte
public sub_84da10
.text segment byte public use32 'CODE'
sub_84da10:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86387c]
fstp dword ptr ds:[unk_b717d8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
