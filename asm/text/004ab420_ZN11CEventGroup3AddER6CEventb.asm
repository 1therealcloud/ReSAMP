.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CPedIntelligence20RecordEventForScriptEii:near
extern _ZN22CEventEditableResponse23ComputeResponseTaskTypeEP4CPedb:near
extern _ZNK22CEventEditableResponse11InformGroupEP4CPed:near
extern _ZNK22CEventEditableResponse11WillRespondEv:near
extern _ZNK22CEventEditableResponse13TriggerLookAtEP4CPed:near
extern _ZNK22CEventEditableResponse22InformRespectedFriendsEP4CPed:near
extern _ZNK22CEventEditableResponse22InformVehicleOccupantsEP4CPed:near
extern _ZNK22CEventEditableResponse25ComputeResponseTaskOfTypeEP4CPedi:near
public _ZN11CEventGroup3AddER6CEventb
public loc_4ab4b4
public loc_4ab4b9
public loc_4ab4e6
public loc_4ab500
public loc_4ab50b
public loc_4ab51e
public loc_4ab529
public loc_4ab551
public loc_4ab576
public loc_4ab589
.text segment byte public use32 'CODE'
_ZN11CEventGroup3AddER6CEventb:
push ecx
push ebx
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, ecx
mov eax, dword ptr [edi + 4]
test eax, eax
je near ptr loc_4ab551
mov eax, dword ptr [esi]
xor bl, bl
mov ecx, esi
mov byte ptr [esp + 0Fh], 1
mov byte ptr [esp + 014h], bl
mov byte ptr [esp + 0Eh], bl
call dword ptr [eax + 024h]
test al, al
je short loc_4ab4b9
mov ecx, dword ptr [edi + 4]
push 04B0h
push ecx
mov ecx, esi
call near ptr _ZNK22CEventEditableResponse25ComputeResponseTaskOfTypeEP4CPedi
mov edx, dword ptr [edi + 4]
push 06A4h
push edx
mov ecx, esi
mov bl, al
call near ptr _ZNK22CEventEditableResponse25ComputeResponseTaskOfTypeEP4CPedi
mov byte ptr [esp + 014h], al
mov eax, dword ptr [edi + 4]
push 012Ch
push eax
mov ecx, esi
call near ptr _ZNK22CEventEditableResponse25ComputeResponseTaskOfTypeEP4CPedi
mov ecx, dword ptr [edi + 4]
push 0
push ecx
mov ecx, esi
mov byte ptr [esp + 016h], al
call near ptr _ZN22CEventEditableResponse23ComputeResponseTaskTypeEP4CPedb
mov ecx, esi
call near ptr _ZNK22CEventEditableResponse11WillRespondEv
test al, al
jne short loc_4ab4b9
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 9
jne short loc_4ab4b4
mov al, byte ptr [esi + 0Ch]
test al, al
jne short loc_4ab4b9
loc_4ab4b4:
mov byte ptr [esp + 0Fh], 0
loc_4ab4b9:
mov ecx, dword ptr [edi + 4]
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 014h]
test al, al
je near ptr loc_4ab589
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 024h]
test al, al
je short loc_4ab529
test bl, bl
je short loc_4ab4e6
mov eax, dword ptr [edi + 4]
push eax
mov ecx, esi
call near ptr _ZNK22CEventEditableResponse11InformGroupEP4CPed
loc_4ab4e6:
mov al, byte ptr [esp + 014h]
test al, al
je short loc_4ab50b
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 9
jne short loc_4ab500
test byte ptr [esi + 025h], 010h
jne short loc_4ab50b
loc_4ab500:
mov eax, dword ptr [edi + 4]
push eax
mov ecx, esi
call near ptr _ZNK22CEventEditableResponse22InformRespectedFriendsEP4CPed
loc_4ab50b:
mov al, byte ptr [esp + 0Eh]
test al, al
je short loc_4ab51e
mov ecx, dword ptr [edi + 4]
push ecx
mov ecx, esi
call near ptr _ZNK22CEventEditableResponse13TriggerLookAtEP4CPed
loc_4ab51e:
mov edx, dword ptr [edi + 4]
push edx
mov ecx, esi
call near ptr _ZNK22CEventEditableResponse22InformVehicleOccupantsEP4CPed
loc_4ab529:
mov eax, dword ptr [edi + 4]
mov edx, dword ptr [esi]
mov ebx, dword ptr [eax + 047Ch]
mov ecx, esi
call dword ptr [edx + 8]
push eax
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
push eax
mov ecx, ebx
call near ptr _ZN16CPedIntelligence20RecordEventForScriptEii
mov al, byte ptr [esp + 0Fh]
test al, al
je short loc_4ab589
loc_4ab551:
cmp dword ptr [edi + 8], 010h
jge short loc_4ab589
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
mov esi, eax
mov al, byte ptr [esp + 018h]
mov byte ptr [esi + 8], al
mov eax, dword ptr [edi + 4]
test eax, eax
je short loc_4ab576
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 020h]
loc_4ab576:
mov eax, dword ptr [edi + 8]
mov dword ptr [edi + eax*4 + 0Ch], esi
inc dword ptr [edi + 8]
pop edi
mov eax, esi
pop esi
pop ebx
pop ecx
ret 8
loc_4ab589:
pop edi
pop esi
xor eax, eax
pop ebx
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
