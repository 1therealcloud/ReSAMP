.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?isVisible@CPickup@@QAE_N@Z:near
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN4CPad21CollectPickupJustDownEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPad9GetTargetEv:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CPickup19GiveUsAPickUpObjectEPP7CObjecti:near
extern _ZN7CPickup6UpdateEP10CPlayerPedP8CVehiclei:near
extern _ZN7CReplay4ModeE:byte
extern _ZN8CPickups17aPickUpsCollectedE:byte
extern _ZN8CPickups20CollectedPickUpIndexE:byte
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern sub_455240:near
extern unk_9788c4:byte
extern unk_9788dc:byte
extern unk_97d640:byte
extern unk_97d644:byte
extern unk_b7cf28:byte
public _ZN8CPickups6UpdateEv
public loc_458e36
public loc_458e7a
public loc_458e9e
public loc_458ea4
public loc_458eaa
public loc_458ecb
public loc_458ee1
public loc_458efb
public loc_458f1a
public loc_458f54
public loc_458f59
public loc_458f99
public loc_458f9b
public loc_458ff0
public loc_459069
public loc_4590a7
public loc_4590b3
public loc_4590b7
.text segment byte public use32 'CODE'
_ZN8CPickups6UpdateEv:
push ecx
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je near ptr loc_4590b7
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
and ecx, 01Fh
imul ecx, ecx, 026Ch
push ebx
mov eax, ecx
cdq
and edx, 01Fh
add eax, edx
push ebp
push esi
push edi
mov edi, eax
lea eax, [ecx + 026Ch]
cdq
and edx, 01Fh
add eax, edx
sar edi, 5
sar eax, 5
cmp edi, eax
jge near ptr loc_458eaa
mov esi, edi
shl esi, 5
add esi, offset unk_9788c4
sub eax, edi
mov edi, eax
mov bl, 0F7h
loc_458e36:
mov al, byte ptr [esi + 018h]
test al, al
je short loc_458ea4
lea edx, [esi - 4]
mov ecx, edx
call near ptr ?isVisible@CPickup@@QAE_N@Z
test al, al
mov cl, byte ptr [esi + 019h]
je short loc_458e7a
or cl, 8
mov al, cl
test al, 1
mov byte ptr [esi + 019h], cl
jne short loc_458ea4
cmp dword ptr [esi], 0
jne short loc_458ea4
push -1
push esi
mov ecx, edx
call near ptr _ZN7CPickup19GiveUsAPickUpObjectEPP7CObjecti
mov eax, dword ptr [esi]
test eax, eax
je short loc_458ea4
push eax
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
jmp short loc_458ea4
loc_458e7a:
mov eax, dword ptr [esi]
and cl, bl
test eax, eax
mov byte ptr [esi + 019h], cl
je short loc_458ea4
test eax, eax
je short loc_458ea4
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi]
add esp, 4
test ecx, ecx
je short loc_458e9e
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_458e9e:
mov dword ptr [esi], 0
loc_458ea4:
add esi, 020h
dec edi
jne short loc_458e36
loc_458eaa:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad21CollectPickupJustDownEv
test al, al
je short loc_458ecb
mov dword ptr ds:[unk_97d644], 6
jmp short loc_458ee1
loc_458ecb:
mov eax, dword ptr ds:[unk_97d644]
dec eax
xor ecx, ecx
test eax, eax
setl cl
dec ecx
and ecx, eax
mov dword ptr ds:[unk_97d644], ecx
loc_458ee1:
mov eax, dword ptr ds:[unk_97d640]
test eax, eax
je short loc_458efb
dec eax
xor edx, edx
test eax, eax
setl dl
dec edx
and edx, eax
mov dword ptr ds:[unk_97d640], edx
loc_458efb:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad9GetTargetEv
test al, al
je short loc_458f1a
mov dword ptr ds:[unk_97d644], 0
loc_458f1a:
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
mov ecx, dword ptr [eax + 047Ch]
push 02BDh
xor bl, bl
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
jne short loc_458f54
mov ecx, dword ptr ds:[_ZN6CWorld7PlayersE]
mov ecx, dword ptr [ecx + 047Ch]
push 0640h
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
mov byte ptr [esp + 013h], 1
je short loc_458f59
loc_458f54:
mov byte ptr [esp + 013h], 0
loc_458f59:
mov eax, dword ptr ds:[unk_b7cf28]
test eax, eax
je short loc_458f9b
mov edx, dword ptr ds:[_ZN6CWorld7PlayersE]
mov ecx, dword ptr [edx + 047Ch]
push 02BDh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
jne short loc_458f99
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
mov ecx, dword ptr [eax + 047Ch]
push 0640h
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
jne short loc_458f99
mov bl, 1
jmp short loc_458f9b
loc_458f99:
xor bl, bl
loc_458f9b:
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
xor edx, edx
mov ecx, 6
div ecx
mov eax, 02AAAAAABh
mov ecx, edx
imul ecx, ecx, 026Ch
imul ecx
mov eax, edx
shr eax, 01Fh
add edx, eax
add ecx, 026Ch
mov edi, edx
mov eax, 02AAAAAABh
imul ecx
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
mov ebp, edx
cmp edi, ebp
jge near ptr loc_4590b3
mov esi, edi
shl esi, 5
add esi, offset unk_9788dc
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_458ff0:
cmp byte ptr [esi], 0
je near ptr loc_4590a7
test byte ptr [esi + 1], 8
je near ptr loc_4590a7
mov al, byte ptr [esp + 013h]
test al, al
je short loc_459069
movzx edx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push edx
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
push eax
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
lea ecx, [esi - 01Ch]
call near ptr _ZN7CPickup6UpdateEP10CPlayerPedP8CVehiclei
test al, al
je short loc_459069
movzx ecx, word ptr [esi - 2]
mov ax, word ptr ds:[_ZN8CPickups20CollectedPickUpIndexE]
shl ecx, 010h
or ecx, edi
movzx edx, ax
inc ax
db 066h,03Dh,014h,00h ; cmp ax, 0x14
mov dword ptr [edx*4 + _ZN8CPickups17aPickUpsCollectedE], ecx
mov word ptr ds:[_ZN8CPickups20CollectedPickUpIndexE], ax
jb short loc_4590a7
mov word ptr ds:[_ZN8CPickups20CollectedPickUpIndexE], 0
jmp short loc_4590a7
loc_459069:
test bl, bl
je short loc_4590a7
cmp byte ptr [esi], 0
je short loc_4590a7
test byte ptr [esi + 1], 8
je short loc_4590a7
push 1
push 0
push 1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
push eax
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
lea ecx, [esi - 01Ch]
call near ptr _ZN7CPickup6UpdateEP10CPlayerPedP8CVehiclei
test al, al
je short loc_4590a7
push edi
call near ptr sub_455240
add esp, 4
loc_4590a7:
inc edi
add esi, 020h
cmp edi, ebp
jl near ptr loc_458ff0
loc_4590b3:
pop edi
pop esi
pop ebp
pop ebx
loc_4590b7:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
