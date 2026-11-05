.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_61FF40:near
public CTask_86D7FC__m1C
public loc_62029c
public loc_6202ad
.text segment byte public use32 'CODE'
CTask_86D7FC__m1C:
mov al, byte ptr [ecx + 8]
test al, al
je short loc_62029c
mov al, 1
ret 4
loc_62029c:
mov eax, dword ptr [ecx + 014h]
test eax, eax
jne short loc_6202ad
mov eax, dword ptr [esp + 4]
push eax
call near ptr _sub_61FF40
loc_6202ad:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
