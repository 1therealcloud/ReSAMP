.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryLock:near
extern _Z16RpGeometryUnlockP10RpGeometry:near
public _sub_734C20
public loc_734c56
.text segment byte public use32 'CODE'
_sub_734C20:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 018h]
push ebx
mov ebx, dword ptr [eax + 8]
test ebx, 01000000h
jne short loc_734c56
test bl, 1
jne short loc_734c56
push 0FFFh
push eax
call near ptr _RpGeometryLock
or ebx, 1
push eax
mov dword ptr [eax + 8], ebx
call near ptr _Z16RpGeometryUnlockP10RpGeometry
add esp, 0Ch
mov al, 1
pop ebx
ret
loc_734c56:
xor al, al
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
