.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4d1680:near
extern unk_b4ea0c:byte
public sub_4d2e10
public loc_4d2e31
.text segment byte public use32 'CODE'
sub_4d2e10:
mov eax, dword ptr [esp + 4]
test byte ptr [eax], 8
je short loc_4d2e31
mov ecx, dword ptr ds:[unk_b4ea0c]
mov edx, dword ptr [ecx + 0Ch]
test edx, edx
je short loc_4d2e31
push eax
mov eax, dword ptr [esp + 0Ch]
call near ptr sub_4d1680
pop ecx
loc_4d2e31:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
