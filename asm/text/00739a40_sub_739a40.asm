.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4KillEv:near
extern _ZN15CProjectileInfo15ms_apProjectileE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CRadar18ClearBlipForEntityE9eBlipTypei:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern unk_c891b8:byte
extern unk_c891c8:byte
public sub_739a40
public loc_739a50
public loc_739a5e
public loc_739a6b
public loc_739a92
public loc_739aea
.text segment byte public use32 'CODE'
sub_739a40:
mov ecx, dword ptr [esp + 4]
push esi
xor esi, esi
mov eax, offset unk_c891b8
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_739a50:
cmp dword ptr [esi*4 + _ZN15CProjectileInfo15ms_apProjectileE], ecx
jne short loc_739a5e
cmp byte ptr [eax], 0
jne short loc_739a6b
loc_739a5e:
inc esi
add eax, 024h
cmp esi, 020h
jl short loc_739a50
xor al, al
pop esi
ret
loc_739a6b:
push edi
lea edi, [esi + esi*8]
shl edi, 2
mov byte ptr [edi + unk_c891b8], 0
mov ecx, dword ptr [edi + unk_c891c8]
test ecx, ecx
je short loc_739a92
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [edi + unk_c891c8], 0
loc_739a92:
mov edi, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov edx, dword ptr [edi]
mov ecx, dword ptr [esi*4 + _ZN15CProjectileInfo15ms_apProjectileE]
sub ecx, edx
mov eax, 013E22CBDh
imul ecx
mov ecx, dword ptr [edi + 4]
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
mov ecx, dword ptr [esi*4 + _ZN15CProjectileInfo15ms_apProjectileE]
push ecx
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi*4 + _ZN15CProjectileInfo15ms_apProjectileE]
add esp, 0Ch
test ecx, ecx
pop edi
je short loc_739aea
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_739aea:
mov dword ptr [esi*4 + _ZN15CProjectileInfo15ms_apProjectileE], 0
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
