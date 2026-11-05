.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858b9c:byte
extern unk_965574:byte
public sub_849270
.text segment byte public use32 'CODE'
sub_849270:
fld dword ptr ds:[unk_858b9c]
fmul dword ptr ds:[unk_858b9c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_965574]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
