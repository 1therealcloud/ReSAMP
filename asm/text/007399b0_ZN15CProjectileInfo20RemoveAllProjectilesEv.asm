.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c:near
extern _ZN15CProjectileInfo15ms_apProjectileE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CRadar18ClearBlipForEntityE9eBlipTypei:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern g_fxMan:byte
extern unk_c891c8:byte
extern unk_c89648:byte
public _ZN15CProjectileInfo20RemoveAllProjectilesEv
public loc_7399c0
public loc_7399e4
public loc_739a2b
.text segment byte public use32 'CODE'
_ZN15CProjectileInfo20RemoveAllProjectilesEv:
push ebx
push ebp
push esi
push edi
mov ebx, offset _ZN15CProjectileInfo15ms_apProjectileE
mov edi, offset unk_c891c8
mov edi, edi
loc_7399c0:
mov al, byte ptr [edi - 010h]
test al, al
mov esi, dword ptr [ebx]
je short loc_739a2b
mov eax, dword ptr [edi]
test eax, eax
mov byte ptr [edi - 010h], 0
je short loc_7399e4
push eax
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov dword ptr [edi], 0
loc_7399e4:
mov ebp, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov edx, dword ptr [ebp]
mov ecx, esi
sub ecx, edx
mov eax, 013E22CBDh
imul ecx
mov ecx, dword ptr [ebp + 4]
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
movzx eax, byte ptr [ecx + edx*1]
shl edx, 8
add eax, edx
push eax
push 3
call near ptr _ZN6CRadar18ClearBlipForEntityE9eBlipTypei
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
add esp, 0Ch
test esi, esi
je short loc_739a2b
mov edx, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [edx]
loc_739a2b:
add edi, 024h
add ebx, 4
cmp edi, offset unk_c89648
jl short loc_7399c0
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h
.text ends
end
