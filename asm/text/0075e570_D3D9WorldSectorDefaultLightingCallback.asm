.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __rwD3D9LightLocalEnable:near
extern __rwD3D9LightsEnable:near
extern __rwD3D9LightsGlobalEnable:near
public _D3D9WorldSectorDefaultLightingCallback
public loc_75e5a3
public loc_75e5bb
public loc_75e5c1
public loc_75e5d0
.text segment byte public use32 'CODE'
_D3D9WorldSectorDefaultLightingCallback:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [eax + 4]
test byte ptr [ecx + 8], 020h
je short loc_75e5d0
push ebp
push esi
push edi
push 2
call near ptr __rwD3D9LightsGlobalEnable
mov edx, dword ptr [esp + 014h]
mov ebp, eax
mov eax, dword ptr ds:[_RwEngineInstance]
add esp, 4
lea edi, [edx + 040h]
inc word ptr [eax + 0Ah]
mov esi, dword ptr [edi]
cmp esi, edi
je short loc_75e5c1
loc_75e5a3:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_75e5bb
test byte ptr [eax + 2], 2
je short loc_75e5bb
push eax
call near ptr __rwD3D9LightLocalEnable
add esp, 4
or ebp, eax
loc_75e5bb:
mov esi, dword ptr [esi]
cmp esi, edi
jne short loc_75e5a3
loc_75e5c1:
push -1
push ebp
call near ptr __rwD3D9LightsEnable
add esp, 8
pop edi
pop esi
pop ebp
ret
loc_75e5d0:
push -1
push 0
call near ptr __rwD3D9LightsEnable
add esp, 8
ret
db 090h,090h,090h
.text ends
end
