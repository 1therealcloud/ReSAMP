.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CPedClothesDesc10InitialiseEv:near
extern _ZN15CPedClothesDescC2Ev:near
extern _ZN7CWanted10InitialiseEv:near
extern _ZTV27CAEPoliceScannerAudioEntity:byte
extern _Znwj:near
extern _eh_handler_571880:near
public _ZN14CPlayerPedData12AllocateDataEv
public loc_5718c5
public loc_5718c7
public loc_5718c9
public loc_5718fa
public loc_5718fc
public loc_571907
.text segment byte public use32 'CODE'
_ZN14CPlayerPedData12AllocateDataEv:
push -1
push offset _eh_handler_571880
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
cmp dword ptr [esi], 0
jne short loc_5718c9
push 029Ch
call near ptr _Znwj
add esp, 4
test eax, eax
je short loc_5718c5
mov dword ptr [eax + 022Ch], 0
mov dword ptr [eax + 021Ch], offset _ZTV27CAEPoliceScannerAudioEntity
jmp short loc_5718c7
loc_5718c5:
xor eax, eax
loc_5718c7:
mov dword ptr [esi], eax
loc_5718c9:
mov ecx, dword ptr [esi]
call near ptr _ZN7CWanted10InitialiseEv
mov eax, dword ptr [esi + 4]
test eax, eax
jne short loc_571907
push 078h
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_5718fa
mov ecx, eax
call near ptr _ZN15CPedClothesDescC2Ev
jmp short loc_5718fc
loc_5718fa:
xor eax, eax
loc_5718fc:
mov dword ptr [esp + 010h], 0FFFFFFFFh
mov dword ptr [esi + 4], eax
loc_571907:
mov ecx, dword ptr [esi + 4]
call near ptr _ZN15CPedClothesDesc10InitialiseEv
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
.text ends
end
