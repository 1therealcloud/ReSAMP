.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioChannelC2Etjt:near
extern _ZTV19CAEStreamingChannel:byte
public _ZN19CAEStreamingChannelC2Et
.text segment byte public use32 'CODE'
_ZN19CAEStreamingChannelC2Et:
mov eax, dword ptr [esp + 8]
push esi
push 010h
push 0BB80h
mov esi, ecx
mov ecx, dword ptr [esp + 010h]
push eax
push ecx
mov ecx, esi
call near ptr _ZN15CAEAudioChannelC2Etjt
xor eax, eax
mov byte ptr [esi + 060h], al
mov byte ptr [esi + 061h], al
mov byte ptr [esi + 062h], al
mov byte ptr [esi + 063h], al
mov byte ptr [esi + 064h], al
mov byte ptr [esi + 065h], al
mov byte ptr [esi + 066h], al
mov byte ptr [esi + 067h], al
mov dword ptr [esi + 068h], eax
mov dword ptr [esi + 06006Ch], eax
mov dword ptr [esi + 060070h], eax
mov dword ptr [esi + 060078h], eax
mov dword ptr [esi + 060084h], eax
mov dword ptr [esi], offset _ZTV19CAEStreamingChannel
mov dword ptr [esi + 060074h], 0FFFFFFFAh
mov dword ptr [esi + 060094h], 03F800000h
mov eax, esi
pop esi
ret 8
.text ends
end
