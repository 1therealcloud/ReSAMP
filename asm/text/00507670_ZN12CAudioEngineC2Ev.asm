.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEScriptAudioEntityC2Ev:near
extern _ZN27CAEPedlessSpeechAudioEntityC2Ev:near
extern _ZTV18CAEDoorAudioEntity:byte
extern _ZTV22CAEFrontendAudioEntity:byte
extern _ZTV22CAETwinLoopSoundEntity:byte
extern _ZTV23CAECollisionAudioEntity:byte
extern _eh_handler_507670:near
public _ZN12CAudioEngineC2Ev
.text segment byte public use32 'CODE'
_ZN12CAudioEngineC2Ev:
push -1
push offset _eh_handler_507670
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
xor edi, edi
mov dword ptr [esi + 0C4h], edi
mov dword ptr [esi + 0B4h], offset _ZTV22CAEFrontendAudioEntity
mov dword ptr [esi + 0160h], edi
mov word ptr [esi + 01D8h], di
mov dword ptr [esi + 01F0h], edi
mov dword ptr [esi + 01F4h], edi
mov eax, offset _ZTV22CAETwinLoopSoundEntity
mov dword ptr [esi + 0150h], eax
mov dword ptr [esi + 0208h], edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi + 01F8h], eax
mov word ptr [esi + 0280h], di
mov dword ptr [esi + 0298h], edi
mov dword ptr [esi + 029Ch], edi
lea ecx, [esi + 02A0h]
mov dword ptr [esp + 014h], edi
call near ptr _ZN20CAEScriptAudioEntityC2Ev
mov dword ptr [esi + 04CCh], edi
mov dword ptr [esi + 04BCh], offset _ZTV23CAECollisionAudioEntity
lea ecx, [esi + 01E38h]
mov byte ptr [esp + 014h], 2
call near ptr _ZN27CAEPedlessSpeechAudioEntityC2Ev
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 01F60h], edi
mov dword ptr [esi + 01FCCh], edi
mov dword ptr [esi + 01FD0h], edi
mov dword ptr [esi + 01FD4h], edi
mov dword ptr [esi + 01F50h], offset _ZTV18CAEDoorAudioEntity
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
