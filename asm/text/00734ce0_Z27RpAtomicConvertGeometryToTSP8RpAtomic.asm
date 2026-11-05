.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryLock:near
extern _Z16RpGeometryUnlockP10RpGeometry:near
public _Z27RpAtomicConvertGeometryToTSP8RpAtomic
public loc_734d18
.text segment byte public use32 'CODE'
_Z27RpAtomicConvertGeometryToTSP8RpAtomic:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 018h]
mov ebx, dword ptr [eax + 8]
test ebx, 01000000h
jne short loc_734d18
test bl, 1
jne short loc_734d18
push 0FFFh
push eax
call near ptr _RpGeometryLock
or ebx, 1
push eax
mov dword ptr [eax + 8], ebx
call near ptr _Z16RpGeometryUnlockP10RpGeometry
add esp, 0Ch
mov eax, esi
pop esi
pop ebx
ret
loc_734d18:
mov eax, dword ptr [esp + 010h]
mov byte ptr [eax], 0
mov eax, esi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
