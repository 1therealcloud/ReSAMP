.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAEVehicleAudioEntity9TerminateEv:near
extern _ZN22CAETwinLoopSoundEntityD2Ev:near
extern _ZN8CAESoundD2Ev:near
extern _ZTV14CAEAudioEntity:byte
extern _ZTV21CAEVehicleAudioEntity:byte
extern _eh_handler_6d0a10:near
public _ZN21CAEVehicleAudioEntityD2Ev
public loc_6d0a4a
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntityD2Ev:
push -1
push offset _eh_handler_6d0a10
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV21CAEVehicleAudioEntity
mov al, byte ptr [esi + 0A4h]
test al, al
mov dword ptr [esp + 010h], 1
je short loc_6d0a4a
call near ptr _ZN21CAEVehicleAudioEntity9TerminateEv
loc_6d0a4a:
lea ecx, [esi + 0184h]
mov byte ptr [esp + 010h], 0
call near ptr _ZN22CAETwinLoopSoundEntityD2Ev
lea ecx, [esi + 8]
mov dword ptr [esp + 010h], 0FFFFFFFFh
mov dword ptr [esi], offset _ZTV14CAEAudioEntity
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
