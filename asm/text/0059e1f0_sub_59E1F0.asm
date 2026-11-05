.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_59de40:near
public _sub_59E1F0
public loc_59e217
.text segment byte public use32 'CODE'
_sub_59E1F0:
mov edx, dword ptr [esp + 4]
fld dword ptr [edx + 038h]
fsub dword ptr [edx + 05Ch]
fcomp dword ptr [ecx + 010h]
fnstsw ax
test ah, 5
jp short loc_59e217
mov eax, dword ptr [ecx + 010h]
push eax
lea eax, [ecx + 014h]
push eax
mov eax, dword ptr [esp + 010h]
push eax
push edx
call near ptr sub_59de40
loc_59e217:
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
