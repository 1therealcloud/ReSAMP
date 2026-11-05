.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpMeshHeaderForAllMeshes:near
public _RpGeometryForAllMeshes
public loc_74ca87
.text segment byte public use32 'CODE'
_RpGeometryForAllMeshes:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 054h]
test eax, eax
je short loc_74ca87
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
push ecx
push edx
push eax
call near ptr __rpMeshHeaderForAllMeshes
add esp, 0Ch
test eax, eax
je short loc_74ca87
mov eax, esi
pop esi
ret
loc_74ca87:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
