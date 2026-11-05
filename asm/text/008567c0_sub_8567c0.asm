.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern unk_c09870:byte
extern unk_c09874:byte
extern unk_c09878:byte
public sub_8567c0
public loc_8567d2
.text segment byte public use32 'CODE'
sub_8567c0:
mov eax, dword ptr ds:[unk_c09870]
test eax, eax
je short loc_8567d2
push eax
call near ptr _ZdlPv
add esp, 4
loc_8567d2:
mov dword ptr ds:[unk_c09870], 0
mov dword ptr ds:[unk_c09874], 0
mov dword ptr ds:[unk_c09878], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
