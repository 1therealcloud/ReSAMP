.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming29IsCarModelNeededInCurrentZoneEi:near
extern _ZN11CPopulation13m_LoadedBoatsE:byte
extern _ZN11CPopulation30LoadSpecificDriverModelsForCarEi:near
extern _ZN15CLoadedCarGroup12CountMembersEv:near
extern _ZN8CCarCtrl20ChooseCarModelToLoadEi:near
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern _ZN9CPopCycle27PickARandomGroupOfOtherPedsEv:near
extern _rand:near
extern unk_8e6da0:byte
extern unk_8e6f08:byte
extern unk_9654bc:byte
extern unk_965528:byte
extern unk_969159:byte
extern unk_96915c:byte
extern unk_96915e:byte
extern unk_96915f:byte
extern unk_969176:byte
extern unk_96917b:byte
public _ZN10CStreaming15StreamOneNewCarEv
public loc_40b511
public loc_40b521
public loc_40b531
public loc_40b541
public loc_40b551
public loc_40b561
public loc_40b594
public loc_40b5a8
public loc_40b5f1
public loc_40b609
public loc_40b61a
public loc_40b61f
public loc_40b625
public loc_40b62f
public loc_40b63d
public loc_40b64e
.text segment byte public use32 'CODE'
_ZN10CStreaming15StreamOneNewCarEv:
mov eax, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
push esi
or esi, 0FFFFFFFFh
test eax, eax
je near ptr loc_40b64e
mov al, byte ptr ds:[unk_969159]
test al, al
je short loc_40b511
push 4
jmp near ptr loc_40b62f
loc_40b511:
mov al, byte ptr ds:[unk_96917b]
test al, al
je short loc_40b521
push 3
jmp near ptr loc_40b62f
loc_40b521:
mov al, byte ptr ds:[unk_96915e]
test al, al
je short loc_40b531
push 01Eh
jmp near ptr loc_40b62f
loc_40b531:
mov al, byte ptr ds:[unk_96915f]
test al, al
je short loc_40b541
push 01Fh
jmp near ptr loc_40b62f
loc_40b541:
mov al, byte ptr ds:[unk_96915c]
test al, al
je short loc_40b551
push 020h
jmp near ptr loc_40b62f
loc_40b551:
mov al, byte ptr ds:[unk_969176]
test al, al
je short loc_40b561
push 021h
jmp near ptr loc_40b62f
loc_40b561:
mov al, byte ptr ds:[unk_9654bc]
test al, al
je short loc_40b5a8
mov ecx, offset _ZN11CPopulation13m_LoadedBoatsE
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
cmp eax, 2
jl short loc_40b594
mov ecx, offset _ZN11CPopulation13m_LoadedBoatsE
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
cmp eax, 2
jg short loc_40b5a8
call near ptr _rand
and eax, 7
cmp al, 3
jne short loc_40b5a8
loc_40b594:
push 01Dh
call near ptr _ZN8CCarCtrl20ChooseCarModelToLoadEi
mov esi, eax
add esp, 4
test esi, esi
jge near ptr loc_40b63d
loc_40b5a8:
mov cl, byte ptr ds:[unk_8e6da0]
mov al, 1
cmp cl, al
je short loc_40b625
cmp byte ptr ds:[unk_8e6f08], al
je short loc_40b625
cmp dword ptr ds:[unk_965528], 01A4h
jne short loc_40b5f1
push 01B6h
call near ptr _ZN10CStreaming29IsCarModelNeededInCurrentZoneEi
add esp, 4
test al, al
jne short loc_40b61a
push 01A4h
call near ptr _ZN10CStreaming29IsCarModelNeededInCurrentZoneEi
add esp, 4
test al, al
je short loc_40b625
mov esi, 01A4h
jmp short loc_40b61f
loc_40b5f1:
push 01A4h
call near ptr _ZN10CStreaming29IsCarModelNeededInCurrentZoneEi
add esp, 4
test al, al
je short loc_40b609
mov esi, 01A4h
jmp short loc_40b61f
loc_40b609:
push 01B6h
call near ptr _ZN10CStreaming29IsCarModelNeededInCurrentZoneEi
add esp, 4
test al, al
je short loc_40b625
loc_40b61a:
mov esi, 01B6h
loc_40b61f:
mov dword ptr ds:[unk_965528], esi
loc_40b625:
test esi, esi
jge short loc_40b63d
call near ptr _ZN9CPopCycle27PickARandomGroupOfOtherPedsEv
push eax
loc_40b62f:
call near ptr _ZN8CCarCtrl20ChooseCarModelToLoadEi
mov esi, eax
add esp, 4
test esi, esi
jl short loc_40b64e
loc_40b63d:
push 8
push esi
call near ptr _ZN10CStreaming12RequestModelEii
push esi
call near ptr _ZN11CPopulation30LoadSpecificDriverModelsForCarEi
add esp, 0Ch
loc_40b64e:
pop esi
ret
.text ends
end
