.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpMeshDestroy:near
public _RpGeometryLock
public loc_74c7f8
.text segment byte public use32 'CODE'
_RpGeometryLock:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
or word ptr [esi + 0Ch], ax
test al, 1
je short loc_74c7f8
mov eax, dword ptr [esi + 054h]
test eax, eax
je short loc_74c7f8
push eax
call near ptr __rpMeshDestroy
add esp, 4
mov dword ptr [esi + 054h], 0
loc_74c7f8:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
