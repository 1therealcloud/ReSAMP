.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CMaths11ms_SinTableE:byte
extern unk_858630:byte
extern unk_866d8c:byte
public sub_84f8c0
.text segment byte public use32 'CODE'
sub_84f8c0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_866d8c]
fstp dword ptr ds:[_ZN6CMaths11ms_SinTableE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
