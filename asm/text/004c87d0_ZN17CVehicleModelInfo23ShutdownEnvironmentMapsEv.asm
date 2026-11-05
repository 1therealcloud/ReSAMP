.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z16RwTextureDestroyP9RwTexture:near
extern _carFrame:byte
extern gpWhiteTexture:byte
extern unk_b4e6bc:byte
public _ZN17CVehicleModelInfo23ShutdownEnvironmentMapsEv
public loc_4c87ff
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo23ShutdownEnvironmentMapsEv:
mov eax, dword ptr ds:[gpWhiteTexture]
push ebx
xor ebx, ebx
push eax
mov byte ptr ds:[unk_b4e6bc], bl
call near ptr _Z16RwTextureDestroyP9RwTexture
mov eax, dword ptr ds:[_carFrame]
add esp, 4
cmp eax, ebx
mov dword ptr ds:[gpWhiteTexture], ebx
je short loc_4c87ff
push eax
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 4
loc_4c87ff:
mov dword ptr ds:[_carFrame], ebx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
