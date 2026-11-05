.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858b0c:byte
extern unk_9654e4:byte
public sub_8490f0
.text segment byte public use32 'CODE'
sub_8490f0:
fld dword ptr ds:[unk_858b0c]
fmul dword ptr ds:[unk_858b0c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_9654e4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
