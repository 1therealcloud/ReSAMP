.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
public _sub_5B0450
.text segment byte public use32 'CODE'
_sub_5B0450:
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov ecx, dword ptr [esp + 014h]
push ecx
push eax
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
mov ecx, dword ptr [esp + 014h]
add esp, 0Ch
mov dword ptr [ecx + 0180h], esi
mov dword ptr [ecx + 017Ch], eax
pop esi
ret
db 090h,090h
.text ends
end
