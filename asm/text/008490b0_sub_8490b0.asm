.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858b0c:byte
extern unk_9654dc:byte
public sub_8490b0
.text segment byte public use32 'CODE'
sub_8490b0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_858b0c]
fstp dword ptr ds:[unk_9654dc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
