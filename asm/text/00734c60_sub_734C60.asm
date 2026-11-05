.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryLock:near
extern _Z16RpGeometryUnlockP10RpGeometry:near
public _sub_734C60
public loc_734c98
.text segment byte public use32 'CODE'
_sub_734C60:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 018h]
mov ebx, dword ptr [eax + 8]
test ebx, 01000000h
jne short loc_734c98
test bl, 1
je short loc_734c98
push 0FFFh
push eax
call near ptr _RpGeometryLock
and ebx, 0FFFFFFFEh
push eax
mov dword ptr [eax + 8], ebx
call near ptr _Z16RpGeometryUnlockP10RpGeometry
add esp, 0Ch
mov eax, esi
pop esi
pop ebx
ret
loc_734c98:
mov eax, dword ptr [esp + 010h]
mov byte ptr [eax], 0
mov eax, esi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
