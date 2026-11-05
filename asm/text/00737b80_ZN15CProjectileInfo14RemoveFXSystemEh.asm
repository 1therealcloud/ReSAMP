.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4KillEv:near
extern _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c:near
extern g_fxMan:byte
public _ZN15CProjectileInfo14RemoveFXSystemEh
public loc_737ba8
public loc_737bb4
.text segment byte public use32 'CODE'
_ZN15CProjectileInfo14RemoveFXSystemEh:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 020h]
test ecx, ecx
je short loc_737bb4
mov al, byte ptr [esp + 8]
test al, al
je short loc_737ba8
push ecx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov dword ptr [esi + 020h], 0
pop esi
ret 4
loc_737ba8:
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 020h], 0
loc_737bb4:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
