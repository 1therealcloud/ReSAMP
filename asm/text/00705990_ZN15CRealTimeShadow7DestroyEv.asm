.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RpLightDestroyP7RpLight:near
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z25_rwObjectHasFrameSetFramePvP7RwFrame:near
extern _ZN13CShadowCamera7DestroyEv:near
public _ZN15CRealTimeShadow7DestroyEv
public loc_7059dd
.text segment byte public use32 'CODE'
_ZN15CRealTimeShadow7DestroyEv:
push esi
mov esi, ecx
lea ecx, [esi + 8]
call near ptr _ZN13CShadowCamera7DestroyEv
lea ecx, [esi + 014h]
call near ptr _ZN13CShadowCamera7DestroyEv
mov eax, dword ptr [esi + 028h]
test eax, eax
mov dword ptr [esi], 0
mov dword ptr [esi + 024h], 0FFFFFFFFh
je short loc_7059dd
push edi
mov edi, dword ptr [eax + 4]
push 0
push eax
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
push edi
call near ptr _Z14RwFrameDestroyP7RwFrame
mov eax, dword ptr [esi + 028h]
push eax
call near ptr _Z14RpLightDestroyP7RpLight
add esp, 010h
mov dword ptr [esi + 028h], 0
pop edi
loc_7059dd:
pop esi
ret
db 090h
.text ends
end
