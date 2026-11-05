.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866d8c:byte
extern unk_bb3dec:byte
public sub_84f840
.text segment byte public use32 'CODE'
sub_84f840:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_866d8c]
fstp dword ptr ds:[unk_bb3dec]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
