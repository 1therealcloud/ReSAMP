.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z18RwCameraShowRasterP8RwCameraPvj:near
extern _ZN14CLoadingScreen9m_bActiveE:byte
extern unk_ba6794:byte
extern unk_c17054:byte
public _Z18psCameraShowRasterP8RwCamera
public loc_745256
public loc_745258
.text segment byte public use32 'CODE'
_Z18psCameraShowRasterP8RwCamera:
mov al, byte ptr ds:[unk_ba6794]
test al, al
jne short loc_745256
mov al, byte ptr ds:[_ZN14CLoadingScreen9m_bActiveE]
test al, al
jne short loc_745256
push 0
jmp short loc_745258
loc_745256:
push 1
loc_745258:
mov eax, dword ptr ds:[unk_c17054]
mov ecx, dword ptr [eax]
mov edx, dword ptr [esp + 8]
push ecx
push edx
call near ptr _Z18RwCameraShowRasterP8RwCameraPvj
add esp, 0Ch
ret
db 090h,090h
.text ends
end
