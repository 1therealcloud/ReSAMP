.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f5d80:near
public _sub_6947E0
public loc_6947f0
public loc_6947f3
.text segment byte public use32 'CODE'
_sub_6947E0:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_6947f0
add eax, 030h
jmp short loc_6947f3
loc_6947f0:
lea eax, [ecx + 4]
loc_6947f3:
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 4]
push ecx
push eax
push edx
call near ptr sub_5f5d80
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
