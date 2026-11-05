.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern unk_c09860:byte
extern unk_c09864:byte
extern unk_c09868:byte
public sub_856780
public loc_856792
.text segment byte public use32 'CODE'
sub_856780:
mov eax, dword ptr ds:[unk_c09860]
test eax, eax
je short loc_856792
push eax
call near ptr _ZdlPv
add esp, 4
loc_856792:
mov dword ptr ds:[unk_c09860], 0
mov dword ptr ds:[unk_c09864], 0
mov dword ptr ds:[unk_c09868], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
