.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6379f0:near
public CTaskSimpleSitDown__m1C
public loc_63996c
public loc_63997d
.text segment byte public use32 'CODE'
CTaskSimpleSitDown__m1C:
mov al, byte ptr [ecx + 9]
test al, al
je short loc_63996c
mov al, 1
ret 4
loc_63996c:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jne short loc_63997d
mov eax, dword ptr [esp + 4]
push eax
call near ptr sub_6379f0
loc_63997d:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
