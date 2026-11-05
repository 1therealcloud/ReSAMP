.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_65d2e0:near
public CTaskComplexFleeAnyMeans__m24
public loc_65d757
public loc_65d76c
.text segment byte public use32 'CODE'
CTaskComplexFleeAnyMeans__m24:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 058Ch]
test edx, edx
je short loc_65d757
mov edx, dword ptr [eax + 046Ch]
test dh, 1
je short loc_65d757
push eax
push 02D4h
call near ptr sub_65d2e0
ret 4
loc_65d757:
mov dl, byte ptr [ecx + 040h]
test dl, dl
push eax
je short loc_65d76c
push 03A0h
call near ptr sub_65d2e0
ret 4
loc_65d76c:
push 0390h
call near ptr sub_65d2e0
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
