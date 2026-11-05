.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN26CPedScriptedTaskRecordData5FlushEv:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZNK11CEventGroup8HasEventEPK6CEvent:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern sub_5f8690:near
extern sub_6357c0:near
extern sub_681820:near
extern unk_c0b1f4:byte
extern unk_c0bbf4:byte
public _ZN22CPedScriptedTaskRecord7ProcessEv
public loc_6085f0
public loc_608606
public loc_60860c
public loc_608627
public loc_608653
public loc_60866d
public loc_608676
public loc_608680
public loc_60869f
public loc_6086bf
public loc_6086d0
public loc_6086f3
public loc_6086fa
.text segment byte public use32 'CODE'
_ZN22CPedScriptedTaskRecord7ProcessEv:
push ebx
push ebp
push esi
push edi
mov esi, offset unk_c0b1f4
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6085f0:
mov ecx, dword ptr [esi - 8]
xor edi, edi
cmp ecx, edi
jne short loc_608606
cmp dword ptr [esi - 4], edi
jne short loc_608606
cmp dword ptr [esi], edi
je near ptr loc_6086fa
loc_608606:
mov eax, dword ptr [esi]
cmp eax, edi
jne short loc_608627
loc_60860c:
mov dword ptr [esi], edi
mov dword ptr [esi - 8], edi
mov dword ptr [esi - 4], edi
mov dword ptr [esi + 4], 3
mov dword ptr [esi - 0Ch], 0FFFFFFFFh
jmp near ptr loc_6086fa
loc_608627:
cmp ecx, edi
je short loc_608653
mov eax, dword ptr [eax + 047Ch]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esi + 4], edi
call near ptr _ZNK11CEventGroup8HasEventEPK6CEvent
test al, al
jne near ptr loc_6086fa
mov ecx, dword ptr [esi]
cmp ecx, edi
je short loc_60860c
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
jmp short loc_60860c
loc_608653:
cmp dword ptr [esi - 4], edi
je near ptr loc_6086fa
mov ecx, dword ptr [esi + 4]
cmp ecx, 5
jne short loc_608680
push eax
call near ptr sub_6357c0
add esp, 4
loc_60866d:
cmp eax, dword ptr [esi - 4]
je near ptr loc_6086fa
loc_608676:
lea ecx, [esi - 0Ch]
call near ptr _ZN26CPedScriptedTaskRecordData5FlushEv
jmp short loc_6086fa
loc_608680:
cmp ecx, 4
jne short loc_60869f
push eax
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
cmp eax, edi
je short loc_608676
mov ecx, dword ptr [esi]
push ecx
lea ecx, [eax + 030h]
call near ptr sub_5f8690
jmp short loc_60866d
loc_60869f:
mov edi, dword ptr [eax + 047Ch]
mov ebx, dword ptr [esi - 4]
lea ebp, [edi + 4]
mov ecx, ebp
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
cmp eax, ebx
jne short loc_6086bf
mov dword ptr [esi + 4], 1
jmp short loc_6086fa
loc_6086bf:
mov eax, dword ptr [ebp]
test eax, eax
jne short loc_6086d0
mov eax, dword ptr [edi + 8]
test eax, eax
jne short loc_6086d0
mov eax, dword ptr [edi + 0Ch]
loc_6086d0:
cmp eax, ebx
je short loc_6086f3
cmp dword ptr [edi + 010h], ebx
je short loc_6086f3
cmp dword ptr [edi + 014h], ebx
je short loc_6086f3
push ebx
mov ecx, ebp
call near ptr sub_681820
test al, al
je short loc_608676
mov dword ptr [esi + 4], 6
jmp short loc_6086fa
loc_6086f3:
mov dword ptr [esi + 4], 2
loc_6086fa:
add esi, 014h
cmp esi, offset unk_c0bbf4
jl near ptr loc_6085f0
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h
.text ends
end
