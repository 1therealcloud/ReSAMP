.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f3ac0:near
public sub_5f3bc0
public loc_5f3bd7
.text segment byte public use32 'CODE'
sub_5f3bc0:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_5f3bd7
add eax, 030h
mov dword ptr [esp + 4], eax
jmp near ptr sub_5f3ac0
loc_5f3bd7:
lea eax, [ecx + 4]
mov dword ptr [esp + 4], eax
jmp near ptr sub_5f3ac0
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
