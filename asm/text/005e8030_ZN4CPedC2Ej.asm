.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN11CPopulation14UpdatePedCountEP4CPedh:near
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN13CAcquaintance17SetAsAcquaintanceEij:near
extern _ZN16CPedIntelligenceC2EP4CPed:near
extern _ZN16CPedIntelligencenwEj:near
extern _ZN17CAEPedAudioEntity10InitialiseEP7CEntity:near
extern _ZN18CTaskComplexFacialC2Ev:near
extern _ZN21CEventAcquaintancePedC2EP4CPed:near
extern _ZN21CEventAcquaintancePedD2Ev:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN23CAEPedSpeechAudioEntityC2Ev:near
extern _ZN23CAEPedWeaponAudioEntity10InitialiseEP7CEntity:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern _ZN5CTasknwEj:near
extern _ZN6CPedIKC2EP4CPed:near
extern _ZN7CWeaponC2Ev:near
extern _ZN7CWeaponD2Ev:near
extern _ZN8CPedType10GetPedFlagEi:near
extern _ZN8CPedType23GetPedTypeAcquaintancesEi:near
extern _ZN9CPhysicalC2Ev:near
extern _ZTV17CAEPedAudioEntity:byte
extern _ZTV22CAETwinLoopSoundEntity:byte
extern _ZTV23CAEPedWeaponAudioEntity:byte
extern _ZTV25CEventAcquaintancePedHate:byte
extern _ZTV4CPed:byte
extern __vector_constructor:near
extern _eh_handler_5e8030:near
extern _rand:near
extern unk_96913f:byte
public _ZN4CPedC2Ej
public loc_5e83b0
public loc_5e84a1
public loc_5e84a3
public loc_5e84e3
public loc_5e84e5
public loc_5e84fb
public loc_5e8524
public loc_5e8526
public loc_5e85fc
.text segment byte public use32 'CODE'
_ZN4CPedC2Ej:
push -1
push offset _eh_handler_5e8030
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 01Ch
push ebx
push ebp
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 010h], esi
call near ptr _ZN9CPhysicalC2Ev
lea ebp, [esi + 0138h]
xor ebx, ebx
mov dword ptr [esi], offset _ZTV4CPed
mov dword ptr [ebp + 010h], ebx
mov dword ptr [ebp], offset _ZTV17CAEPedAudioEntity
mov dword ptr [ebp + 0B8h], ebx
mov dword ptr [ebp + 0A8h], offset _ZTV22CAETwinLoopSoundEntity
mov word ptr [ebp + 0130h], bx
mov dword ptr [ebp + 0148h], ebx
mov dword ptr [ebp + 014Ch], ebx
mov dword ptr [esp + 034h], ebx
mov dword ptr [ebp + 094h], ebx
mov byte ptr [ebp + 07Ch], bl
mov dword ptr [ebp + 09Ch], ebx
mov dword ptr [ebp + 0A0h], ebx
mov dword ptr [ebp + 0A4h], ebx
lea ecx, [esi + 0294h]
mov byte ptr [esp + 034h], 1
call near ptr _ZN23CAEPedSpeechAudioEntityC2Ev
lea edi, [esi + 0394h]
mov dword ptr [edi + 010h], ebx
mov dword ptr [edi + 084h], ebx
mov dword ptr [edi + 088h], ebx
mov dword ptr [edi + 08Ch], ebx
mov dword ptr [edi + 09Ch], ebx
mov byte ptr [edi + 07Eh], bl
mov dword ptr [edi + 090h], ebx
mov byte ptr [edi + 07Ch], bl
mov byte ptr [edi + 07Dh], bl
mov dword ptr [edi + 094h], ebx
mov dword ptr [edi + 098h], ebx
mov dword ptr [edi], offset _ZTV23CAEPedWeaponAudioEntity
mov dword ptr [edi + 0A4h], ebx
mov byte ptr [edi + 0A0h], bl
xor ecx, ecx
mov dword ptr [esi + 04D8h], ebx
mov dword ptr [esi + 04DCh], ebx
lea eax, [esi + 04E0h]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
push esi
lea ecx, [esi + 050Ch]
mov byte ptr [esp + 038h], 3
call near ptr _ZN6CPedIKC2EP4CPed
mov edx, dword ptr [esp + 03Ch]
push offset _ZN7CWeaponD2Ev
push offset _ZN7CWeaponC2Ev
mov eax, 042C80000h
push 0Dh
mov dword ptr [esi + 0540h], eax
mov dword ptr [esi + 0544h], eax
push 01Ch
lea eax, [esi + 05A0h]
push eax
mov dword ptr [esi + 0548h], ebx
mov dword ptr [esi + 0598h], edx
call near ptr __vector_constructor
mov cl, byte ptr [esi + 036h]
mov eax, dword ptr [esi + 040h]
and cl, 0FBh
or cl, 3
or eax, 010000010h
mov byte ptr [esp + 034h], 4
mov byte ptr [esi + 036h], cl
mov dword ptr [esi + 040h], eax
mov byte ptr [esi + 0484h], 1
mov eax, ebx
mov dword ptr [esi + 058Ch], ebx
mov dword ptr [esi + 052Ch], ebx
mov dword ptr [esi + 0744h], ebx
mov dword ptr [esi + 074Ch], ebx
mov dword ptr [esi + 0748h], ebx
mov dword ptr [esi + 0750h], ebx
mov dword ptr [esi + 0550h], ebx
mov dword ptr [esi + 0554h], ebx
lea edx, [esi + 056Ch]
mov dword ptr [edx], eax
mov ecx, ebx
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
lea ecx, [esi + 0578h]
mov edx, ebx
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], eax
mov eax, 1
mov dword ptr [esi + 0530h], eax
mov dword ptr [esi + 0534h], eax
mov eax, dword ptr [esi + 046Ch]
and eax, 0FFFE2000h
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 01Ch], 03F800000h
mov edx, dword ptr [esp + 01Ch]
or eax, 02000h
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 018h], ebx
mov dword ptr [esi + 0558h], ebx
mov dword ptr [esi + 0560h], 041700000h
mov dword ptr [esi + 0564h], 03DCCCCCDh
mov dword ptr [esi + 055Ch], ebx
mov dword ptr [esi + 0568h], ebx
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 018h], ebx
mov dword ptr [ecx + 8], edx
mov byte ptr [esi + 0719h], 028h
mov dword ptr [esi + 0594h], ebx
mov dword ptr [esi + 0128h], ebx
mov dword ptr [esi + 0538h], ebx
mov dword ptr [esi + 0730h], ebx
mov dword ptr [esi + 0734h], 03F800000h
mov dword ptr [esi + 071Ch], ebx
mov dword ptr [esi + 0738h], ebx
mov dword ptr [esi + 073Ch], ebx
mov dword ptr [esi + 0584h], ebx
mov dword ptr [esi + 0588h], 047C34FFFh
mov dword ptr [esi + 08Ch], 0428C0000h
mov dword ptr [esi + 090h], 042C80000h
mov dword ptr [esi + 098h], 03BBB3EE7h
mov dword ptr [esi + 09Ch], 03D4CCCCDh
mov byte ptr [esi + 0754h], 0FFh
mov dword ptr [esi + 046Ch], eax
call near ptr _rand
mov ecx, dword ptr [esi + 046Ch]
mov edx, dword ptr [esi + 0474h]
and al, 3
neg al
push esi
mov dword ptr [esi + 0470h], 06100000h
sbb eax, eax
inc eax
and eax, 1
or eax, 0FFFFC000h
shl eax, 011h
and ecx, 01FFFFh
or eax, ecx
mov dword ptr [esi + 046Ch], eax
mov eax, dword ptr [esi + 0478h]
and edx, 020000000h
and eax, 0FFC21020h
or edx, 04000000h
or eax, 021000h
mov ecx, edi
mov dword ptr [esi + 0474h], edx
mov dword ptr [esi + 0478h], eax
call near ptr _ZN23CAEPedWeaponAudioEntity10InitialiseEP7CEntity
push esi
mov ecx, ebp
call near ptr _ZN17CAEPedAudioEntity10InitialiseEP7CEntity
mov eax, dword ptr [esi + 0598h]
push eax
call near ptr _ZN8CPedType23GetPedTypeAcquaintancesEi
mov ecx, dword ptr [eax]
mov dword ptr [esi + 04E0h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esi + 04E4h], edx
mov ecx, dword ptr [eax + 8]
mov dword ptr [esi + 04E8h], ecx
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [esi + 04ECh], edx
mov eax, dword ptr [eax + 010h]
mov dword ptr [esi + 04F0h], eax
mov eax, 037h
mov dword ptr [esi + 070Ch], eax
mov dword ptr [esi + 0710h], eax
add esp, 4
mov byte ptr [esi + 0718h], bl
lea eax, [esi + 05A4h]
mov ecx, 0Dh
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5e83b0:
mov dword ptr [eax - 4], ebx
mov dword ptr [eax], ebx
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 0Ch], ebx
add eax, 01Ch
dec ecx
jne short loc_5e83b0
push 1
push ebx
push ebx
mov ecx, esi
mov byte ptr [esi + 072Ch], 1
mov byte ptr [esi + 072Dh], 4
mov byte ptr [esi + 072Eh], bl
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
or edi, 0FFFFFFFFh
push 0294h
mov byte ptr [esi + 071Ah], 03Ch
mov byte ptr [esi + 0760h], 0FFh
mov dword ptr [esi + 0764h], ebx
mov dword ptr [esi + 0768h], ebx
mov dword ptr [esi + 0FCh], ebx
mov dword ptr [esi + 0784h], ebx
mov byte ptr [esi + 0460h], bl
mov dword ptr [esi + 0468h], ebx
mov dword ptr [esi + 0740h], edi
mov word ptr [esi + 0756h], bx
mov byte ptr [esi + 072Fh], bl
mov dword ptr [esi + 054Ch], ebx
mov dword ptr [esi + 0590h], ebx
mov dword ptr [esi + 04F4h], ebx
mov dword ptr [esi + 04F8h], ebx
mov dword ptr [esi + 04FCh], ebx
mov dword ptr [esi + 0500h], ebx
mov word ptr [esi + 0504h], bx
mov word ptr [esi + 0506h], bx
mov word ptr [esi + 0508h], bx
mov word ptr [esi + 050Ah], bx
mov dword ptr [esi + 0788h], ebx
mov dword ptr [esi + 078Ch], ebx
mov dword ptr [esi + 0798h], edi
call near ptr _ZN16CPedIntelligencenwEj
add esp, 4
mov dword ptr [esp + 03Ch], eax
cmp eax, ebx
mov byte ptr [esp + 034h], 5
je short loc_5e84a1
push esi
mov ecx, eax
call near ptr _ZN16CPedIntelligenceC2EP4CPed
jmp short loc_5e84a3
loc_5e84a1:
xor eax, eax
loc_5e84a3:
mov dword ptr [esi + 047Ch], eax
mov eax, dword ptr [esi + 0598h]
cmp eax, ebx
mov byte ptr [esp + 034h], 4
mov dword ptr [esi + 0480h], ebx
je short loc_5e84fb
cmp eax, 1
je short loc_5e84fb
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 03Ch], eax
cmp eax, ebx
mov byte ptr [esp + 034h], 6
je short loc_5e84e3
mov ecx, eax
call near ptr _ZN18CTaskComplexFacialC2Ev
jmp short loc_5e84e5
loc_5e84e3:
xor eax, eax
loc_5e84e5:
mov ecx, dword ptr [esi + 047Ch]
push 3
push eax
add ecx, 4
mov byte ptr [esp + 03Ch], 4
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
loc_5e84fb:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 03Ch], eax
cmp eax, ebx
mov byte ptr [esp + 034h], 7
je short loc_5e8524
push 041000000h
push ebx
push 1
push ebx
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_5e8526
loc_5e8524:
xor eax, eax
loc_5e8526:
mov ecx, dword ptr [esi + 047Ch]
push ebx
push 4
push eax
add ecx, 4
mov byte ptr [esp + 040h], 4
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
push ebx
push esi
mov dword ptr [esi + 0758h], ebx
mov dword ptr [esi + 0790h], 03F800000h
mov word ptr [esi + 0794h], di
call near ptr _ZN11CPopulation14UpdatePedCountEP4CPedh
mov edx, dword ptr [esi + 0474h]
mov ecx, dword ptr [esi + 0478h]
and edx, 0DFFFFFFFh
and ecx, 0FFFFFFDFh
mov dword ptr [esi + 0474h], edx
mov dword ptr [esi + 0478h], ecx
mov al, byte ptr ds:[unk_96913f]
add esp, 8
db 03Ah,0C3h ; cmp al, bl
je short loc_5e85fc
mov eax, dword ptr [esi + 0598h]
cmp eax, ebx
je short loc_5e85fc
cmp eax, 1
je short loc_5e85fc
push ebx
call near ptr _ZN8CPedType10GetPedFlagEi
add esp, 4
push eax
push 4
lea ecx, [esi + 04E0h]
call near ptr _ZN13CAcquaintance17SetAsAcquaintanceEij
push edi
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
lea ecx, [esp + 018h]
call near ptr _ZN21CEventAcquaintancePedC2EP4CPed
mov edi, offset _ZTV25CEventAcquaintancePedHate
mov dword ptr [esp + 014h], edi
mov eax, dword ptr [esi + 047Ch]
push ebx
lea ecx, [esp + 018h]
push ecx
lea ecx, [eax + 068h]
mov byte ptr [esp + 03Ch], 8
mov word ptr [esp + 02Ah], 03E8h
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 014h]
mov byte ptr [esp + 034h], 4
mov dword ptr [esp + 014h], edi
call near ptr _ZN21CEventAcquaintancePedD2Ev
loc_5e85fc:
mov ecx, dword ptr [esp + 02Ch]
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 028h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
