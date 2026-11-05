.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo11AddPedModelEi:near
extern _ZN11CPopulation19FindPedRaceFromNameEPc:near
extern _ZN12CAnimManager16GetAnimGroupNameE12AssocGroupId:near
extern _ZN14CBaseModelInfo11SetColModelEP9CColModelb:near
extern _ZN14CBaseModelInfo16SetTexDictionaryEPKc:near
extern _ZN14CTempColModels15ms_colModelPed1E:byte
extern _ZN23CAEPedSpeechAudioEntity15GetAudioPedTypeEPc:near
extern _ZN23CAEPedSpeechAudioEntity8GetVoiceEPcs:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _ZN8CPedType11FindPedTypeEPc:near
extern _ZN9CPedStats14GetPedStatTypeEPc:near
extern _animationStyleCount:byte
extern aDSSSSSXXSDDSSS:byte
extern sscanf:near
public _ZN11CFileLoader13LoadPedObjectEPKc
public loc_5b7515
public loc_5b7524
public loc_5b7544
public loc_5b7548
public loc_5b754d
public loc_5b755d
public loc_5b755f
.text segment byte public use32 'CODE'
_ZN11CFileLoader13LoadPedObjectEPKc:
sub esp, 0128h
push ebx
push ebp
push esi
push edi
lea eax, [esp + 0FCh]
push eax
mov ebx, dword ptr ds:[_animationStyleCount]
lea ecx, [esp + 0C4h]
push ecx
lea edx, [esp + 054h]
push edx
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 028h]
push ecx
lea edx, [esp + 038h]
push edx
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 03Ch]
push ecx
lea edx, [esp + 098h]
push edx
lea eax, [esp + 084h]
push eax
lea ecx, [esp + 0B8h]
push ecx
lea edx, [esp + 0D4h]
push edx
mov edx, dword ptr [esp + 016Ch]
lea eax, [esp + 064h]
push eax
lea ecx, [esp + 044h]
push ecx
push offset aDSSSSSXXSDDSSS
push edx
mov dword ptr [esp + 050h], 0FFFFFFFFh
call near ptr sscanf
mov eax, dword ptr [esp + 050h]
push eax
call near ptr _ZN10CModelInfo11AddPedModelEi
lea ecx, [esp + 078h]
add esp, 044h
push ecx
mov esi, eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
lea edx, [esp + 0A8h]
push edx
mov ecx, esi
mov dword ptr [esi + 4], eax
call near ptr _ZN14CBaseModelInfo16SetTexDictionaryEPKc
mov eax, dword ptr [esi]
lea ecx, [esp + 024h]
push ecx
mov ecx, esi
call dword ptr [eax + 030h]
push 0
push offset _ZN14CTempColModels15ms_colModelPed1E
mov ecx, esi
call near ptr _ZN14CBaseModelInfo11SetColModelEP9CColModelb
lea edx, [esp + 090h]
push edx
call near ptr _ZN8CPedType11FindPedTypeEPc
mov dword ptr [esi + 028h], eax
lea eax, [esp + 064h]
push eax
call near ptr _ZN9CPedStats14GetPedStatTypeEPc
mov dword ptr [esi + 02Ch], eax
mov eax, dword ptr ds:[_animationStyleCount]
add esp, 8
xor ebp, ebp
test eax, eax
jle short loc_5b755f
loc_5b7515:
push ebp
call near ptr _ZN12CAnimManager16GetAnimGroupNameE12AssocGroupId
add esp, 4
mov edi, eax
lea ecx, [esp + 078h]
loc_5b7524:
mov dl, byte ptr [ecx]
mov al, dl
cmp dl, byte ptr [edi]
jne short loc_5b7548
test al, al
je short loc_5b7544
mov dl, byte ptr [ecx + 1]
mov al, dl
cmp dl, byte ptr [edi + 1]
jne short loc_5b7548
add ecx, 2
add edi, 2
test al, al
jne short loc_5b7524
loc_5b7544:
xor eax, eax
jmp short loc_5b754d
loc_5b7548:
sbb eax, eax
sbb eax, -1
loc_5b754d:
test eax, eax
je short loc_5b755d
mov eax, dword ptr ds:[_animationStyleCount]
inc ebp
cmp ebp, eax
jl short loc_5b7515
jmp short loc_5b755f
loc_5b755d:
mov ebx, ebp
loc_5b755f:
mov dword ptr [esi + 024h], ebx
mov ax, word ptr [esp + 020h]
mov word ptr [esi + 030h], ax
mov cx, word ptr [esp + 01Ch]
mov word ptr [esi + 032h], cx
mov eax, dword ptr [esp + 014h]
mov dl, byte ptr [esp + 018h]
inc eax
mov byte ptr [esi + 039h], al
lea eax, [esp + 034h]
inc dl
push eax
mov byte ptr [esi + 038h], dl
call near ptr _ZN11CPopulation19FindPedRaceFromNameEPc
lea ecx, [esp + 050h]
push ecx
mov byte ptr [esi + 03Ah], al
call near ptr _ZN23CAEPedSpeechAudioEntity15GetAudioPedTypeEPc
lea edx, [esp + 0C8h]
mov edi, eax
push edi
push edx
mov word ptr [esi + 03Ch], di
call near ptr _ZN23CAEPedSpeechAudioEntity8GetVoiceEPcs
mov word ptr [esi + 03Eh], ax
lea eax, [esp + 010Ch]
push edi
push eax
call near ptr _ZN23CAEPedSpeechAudioEntity8GetVoiceEPcs
mov cx, word ptr [esi + 03Eh]
add esp, 018h
pop edi
mov word ptr [esi + 040h], ax
mov word ptr [esi + 042h], cx
mov eax, dword ptr [esp + 0Ch]
pop esi
pop ebp
pop ebx
add esp, 0128h
ret
.text ends
end
