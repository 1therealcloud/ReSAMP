.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESound18StopSoundAndForgetEv:near
extern _ZN8CAESoundD2Ev:near
extern _ZTV14CAEAudioEntity:byte
extern _ZTV22CAETwinLoopSoundEntity:byte
extern _eh_handler_4f2b80:near
public _ZN22CAETwinLoopSoundEntityD2Ev
public loc_4f2bc8
public loc_4f2bdd
public loc_4f2be4
.text segment byte public use32 'CODE'
_ZN22CAETwinLoopSoundEntityD2Ev:
push -1
push offset _eh_handler_4f2b80
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset _ZTV22CAETwinLoopSoundEntity
xor edi, edi
cmp word ptr [esi + 088h], di
mov dword ptr [esp + 014h], edi
je short loc_4f2be4
mov ecx, dword ptr [esi + 0A0h]
cmp ecx, edi
je short loc_4f2bc8
call near ptr _ZN8CAESound18StopSoundAndForgetEv
mov dword ptr [esi + 0A0h], edi
loc_4f2bc8:
mov ecx, dword ptr [esi + 0A4h]
cmp ecx, edi
je short loc_4f2bdd
call near ptr _ZN8CAESound18StopSoundAndForgetEv
mov dword ptr [esi + 0A4h], edi
loc_4f2bdd:
mov word ptr [esi + 088h], di
loc_4f2be4:
lea ecx, [esi + 8]
mov dword ptr [esp + 014h], 0FFFFFFFFh
mov dword ptr [esi], offset _ZTV14CAEAudioEntity
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
