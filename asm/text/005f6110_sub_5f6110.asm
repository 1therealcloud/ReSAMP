.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f3dd0:near
public sub_5f6110
public loc_5f6120
public loc_5f6123
.text segment byte public use32 'CODE'
sub_5f6110:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_5f6120
add eax, 030h
jmp short loc_5f6123
loc_5f6120:
lea eax, [ecx + 4]
loc_5f6123:
mov edx, dword ptr [esp + 014h]
push edx
mov edx, dword ptr [esp + 014h]
push edx
mov edx, dword ptr [esp + 014h]
push edx
mov edx, dword ptr [esp + 014h]
push edx
push eax
push ecx
call near ptr sub_5f3dd0
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
