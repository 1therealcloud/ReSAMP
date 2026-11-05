.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
public _Z16RpLightSetRadiusP7RpLightf
public loc_751a8c
.text segment byte public use32 'CODE'
_Z16RpLightSetRadiusP7RpLightf:
mov ecx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
mov dword ptr [esi + 014h], ecx
test eax, eax
je short loc_751a8c
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_751a8c:
mov eax, esi
pop esi
ret
.text ends
end
