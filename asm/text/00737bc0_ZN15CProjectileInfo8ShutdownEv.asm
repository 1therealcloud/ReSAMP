.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c:near
extern g_fxMan:byte
extern unk_c891c8:byte
extern unk_c89648:byte
public _ZN15CProjectileInfo8ShutdownEv
public loc_737bc6
public loc_737bdd
.text segment byte public use32 'CODE'
_ZN15CProjectileInfo8ShutdownEv:
push esi
mov esi, offset unk_c891c8
loc_737bc6:
mov eax, dword ptr [esi]
test eax, eax
je short loc_737bdd
push eax
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov dword ptr [esi], 0
loc_737bdd:
add esi, 024h
cmp esi, offset unk_c89648
jl short loc_737bc6
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
