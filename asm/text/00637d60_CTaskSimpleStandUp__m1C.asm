.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_631410:near
public CTaskSimpleStandUp__m1C
public loc_637d6c
public loc_637d7d
.text segment byte public use32 'CODE'
CTaskSimpleStandUp__m1C:
mov al, byte ptr [ecx + 9]
test al, al
je short loc_637d6c
mov al, 1
ret 4
loc_637d6c:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jne short loc_637d7d
mov eax, dword ptr [esp + 4]
push eax
call near ptr sub_631410
loc_637d7d:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
