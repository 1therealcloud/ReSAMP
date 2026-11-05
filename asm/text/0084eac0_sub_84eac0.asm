.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_864ff8:byte
extern unk_b9b7e0:byte
public sub_84eac0
.text segment byte public use32 'CODE'
sub_84eac0:
fld dword ptr ds:[unk_864ff8]
fmul dword ptr ds:[unk_864ff8]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b9b7e0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
