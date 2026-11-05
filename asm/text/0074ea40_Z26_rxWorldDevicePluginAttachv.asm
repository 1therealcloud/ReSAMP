.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9WorldRestoreCallback:near
extern __rpD3D9LightPluginAttach:near
extern __rpD3D9UsageFlagPluginAttach:near
extern __rwD3D9DeviceGetRestoreCallback:near
extern __rwD3D9DeviceSetRestoreCallback:near
extern unk_c9251c:byte
public _Z26_rxWorldDevicePluginAttachv
public loc_74ea5a
public loc_74ea5c
.text segment byte public use32 'CODE'
_Z26_rxWorldDevicePluginAttachv:
push esi
call near ptr __rpD3D9LightPluginAttach
test eax, eax
je short loc_74ea5a
call near ptr __rpD3D9UsageFlagPluginAttach
test eax, eax
je short loc_74ea5a
mov esi, 1
jmp short loc_74ea5c
loc_74ea5a:
xor esi, esi
loc_74ea5c:
call near ptr __rwD3D9DeviceGetRestoreCallback
push offset _D3D9WorldRestoreCallback
mov dword ptr ds:[unk_c9251c], eax
call near ptr __rwD3D9DeviceSetRestoreCallback
add esp, 4
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
