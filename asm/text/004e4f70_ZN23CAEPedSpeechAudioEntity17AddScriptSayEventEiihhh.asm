.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming10IsVeryBusyEv:near
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAEAudioUtility19FindVehicleOfPlayerEv:near
extern _ZN23CAEPedSpeechAudioEntity17LoadAndPlaySpeechEj:near
extern _ZN23CAEPedSpeechAudioEntity20s_bAllSpeechDisabledE:byte
extern sub_4e4400:near
extern sub_4e4950:near
extern unk_8c80e8:byte
extern unk_b613e5:byte
extern unk_b6f065:byte
public _ZN23CAEPedSpeechAudioEntity17AddScriptSayEventEiihhh
public loc_4e4fbc
public loc_4e4ff9
public loc_4e5000
public loc_4e501c
public loc_4e508b
public loc_4e50aa
public loc_4e50c5
public loc_4e50d7
public loc_4e50d8
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity17AddScriptSayEventEiihhh:
push esi
mov esi, ecx
mov al, byte ptr [esi + 090h]
test al, al
je near ptr loc_4e50d8
mov al, byte ptr ds:[_ZN23CAEPedSpeechAudioEntity20s_bAllSpeechDisabledE]
test al, al
jne near ptr loc_4e50d8
mov al, byte ptr ds:[unk_b6f065]
test al, al
jne near ptr loc_4e50d8
cmp dword ptr [esp + 8], 035h
jne near ptr loc_4e50d8
mov al, byte ptr [esi + 099h]
test al, al
je short loc_4e4fbc
mov al, byte ptr [esp + 010h]
test al, al
je near ptr loc_4e50d8
loc_4e4fbc:
mov al, byte ptr [esi + 098h]
test al, al
jne near ptr loc_4e50d8
call near ptr _ZN10CStreaming10IsVeryBusyEv
test al, al
jne near ptr loc_4e50d8
cmp word ptr [esi + 092h], 2
push edi
jne short loc_4e5000
mov al, byte ptr ds:[unk_b613e5]
test al, al
je short loc_4e4ff9
mov al, byte ptr [esi + 098h]
test al, al
je near ptr loc_4e50d7
loc_4e4ff9:
mov edi, 5
jmp short loc_4e501c
loc_4e5000:
mov ecx, esi
call near ptr sub_4e4950
mov edi, eax
test di, di
jl near ptr loc_4e50d7
cmp di, 5
jge near ptr loc_4e50d7
loc_4e501c:
mov eax, dword ptr [esp + 010h]
push eax
mov ecx, esi
call near ptr sub_4e4400
test al, al
je near ptr loc_4e50d7
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + 035h]
mov al, byte ptr [esp + 01Ch]
mov cl, byte ptr [esp + 018h]
mov dword ptr [esp + 014h], edx
mov byte ptr [esi + 09Bh], al
mov eax, dword ptr [esi + 4]
fild dword ptr [esp + 014h]
mov byte ptr [esi + 09Ch], cl
fstp dword ptr [esi + 0ACh]
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_4e508b
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_4e508b
call near ptr _ZN15CAEAudioUtility19FindVehicleOfPlayerEv
mov edx, dword ptr [esi + 4]
cmp dword ptr [edx + 058Ch], eax
jne short loc_4e508b
mov byte ptr [esi + 09Bh], 1
loc_4e508b:
mov ax, word ptr [esi + 092h]
db 066h,03Dh,02h,00h ; cmp ax, 2
jne short loc_4e50aa
fld dword ptr ds:[unk_8c80e8]
fadd dword ptr [esi + 0ACh]
fstp dword ptr [esi + 0ACh]
loc_4e50aa:
db 066h,03Dh,02h,00h ; cmp ax, 2
mov word ptr [esi + 0A8h], di
mov byte ptr [esi + 098h], 1
jne short loc_4e50c5
mov byte ptr ds:[unk_b613e5], 1
loc_4e50c5:
push 0
mov ecx, esi
mov word ptr [esi + 0B0h], 0FFFFh
call near ptr _ZN23CAEPedSpeechAudioEntity17LoadAndPlaySpeechEj
loc_4e50d7:
pop edi
loc_4e50d8:
pop esi
ret 014h
db 090h,090h,090h,090h
.text ends
end
