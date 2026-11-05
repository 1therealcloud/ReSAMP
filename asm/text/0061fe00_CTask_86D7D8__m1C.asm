.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_61FD20:near
public CTask_86D7D8__m1C
public loc_61fe0c
public loc_61fe1d
.text segment byte public use32 'CODE'
CTask_86D7D8__m1C:
mov al, byte ptr [ecx + 8]
test al, al
je short loc_61fe0c
mov al, 1
ret 4
loc_61fe0c:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jne short loc_61fe1d
mov eax, dword ptr [esp + 4]
push eax
call near ptr _sub_61FD20
loc_61fe1d:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
