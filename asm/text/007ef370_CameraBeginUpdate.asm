.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __rwFrameSyncDirty:near
extern __rwPipeInitForCamera:near
public _CameraBeginUpdate
public loc_7ef3a5
.text segment byte public use32 'CODE'
_CameraBeginUpdate:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 8]
mov dword ptr [eax], esi
call near ptr __rwFrameSyncDirty
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push esi
push 0
mov eax, dword ptr [ecx + 04Ch]
call eax
add esp, 0Ch
test eax, eax
je short loc_7ef3a5
push esi
call near ptr __rwPipeInitForCamera
add esp, 4
mov eax, esi
pop esi
ret
loc_7ef3a5:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
