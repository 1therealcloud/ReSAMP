.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleCarCloseDoorFromOutside__ctor:near
extern CTaskSimpleCarCloseDoorFromOutside__dtor:near
extern CTaskSimpleCarCloseDoorFromOutside__m18:near
extern CVector__Magnitude:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed:near
extern _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib:near
extern _ZN23CTaskSimpleCarSetPedOutD2Ev:near
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _ZN8CVehicle20ClearGettingOutFlagsEh:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_641100:near
extern dummy_63BAB0:near
extern sub_4abca0:near
extern unk_858cc4:byte
extern unk_858ee4:byte
public _ZN20CTaskComplexLeaveCar13MakeAbortableEP4CPediPK6CEvent
public loc_641136
public loc_641176
public loc_6411e6
public loc_641226
public loc_641293
public loc_6412a9
public loc_64130d
public loc_641323
public loc_64139f
public loc_6413d6
public loc_6413e6
public loc_641456
public loc_64146d
public loc_641470
public loc_64149d
public loc_6414a7
public loc_6414cb
public loc_6414e0
public loc_6414f6
.text segment byte public use32 'CODE'
_ZN20CTaskComplexLeaveCar13MakeAbortableEP4CPediPK6CEvent:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_641100
push eax
mov dword ptr fs:[0], esp
sub esp, 060h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_641136
mov al, 1
pop esi
mov ecx, dword ptr [esp + 060h]
mov dword ptr fs:[0], ecx
add esp, 06Ch
ret 0Ch
loc_641136:
mov eax, dword ptr [esp + 078h]
cmp eax, 2
push ebx
push edi
jne near ptr loc_641226
mov ebx, dword ptr [esp + 084h]
mov ecx, dword ptr [esi + 8]
mov edi, dword ptr [esp + 07Ch]
mov eax, dword ptr [ecx]
push ebx
push 2
push edi
call dword ptr [eax + 018h]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je short loc_6411e6
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_641176
push edi
mov ecx, esi
call near ptr dummy_63BAB0
loc_641176:
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [esi + 0Ch]
push 0
push ecx
push edx
lea ecx, [esp + 030h]
call near ptr CTaskSimpleCarCloseDoorFromOutside__ctor
push ebx
push 2
push edi
lea ecx, [esp + 030h]
mov dword ptr [esp + 080h], 0
call near ptr CTaskSimpleCarCloseDoorFromOutside__m18
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [esi + 0Ch]
xor eax, eax
mov al, byte ptr [esi + 018h]
push eax
push ecx
push edx
lea ecx, [esp + 018h]
call near ptr _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib
push edi
lea ecx, [esp + 010h]
mov byte ptr [esp + 078h], 1
call near ptr _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed
lea ecx, [esp + 0Ch]
mov byte ptr [esp + 074h], 0
call near ptr _ZN23CTaskSimpleCarSetPedOutD2Ev
lea ecx, [esp + 024h]
mov dword ptr [esp + 074h], 0FFFFFFFFh
call near ptr CTaskSimpleCarCloseDoorFromOutside__dtor
loc_6411e6:
mov ecx, dword ptr [esi + 0Ch]
xor eax, eax
mov al, byte ptr [esi + 020h]
push eax
call near ptr _ZN8CVehicle20ClearGettingOutFlagsEh
mov eax, dword ptr [esi + 0Ch]
mov cl, byte ptr [esi + 021h]
mov byte ptr [esi + 020h], 0
mov dl, byte ptr [eax + 0485h]
pop edi
sub dl, cl
mov byte ptr [eax + 0485h], dl
pop ebx
mov byte ptr [esi + 021h], 0
mov al, 1
pop esi
mov ecx, dword ptr [esp + 060h]
mov dword ptr fs:[0], ecx
add esp, 06Ch
ret 0Ch
loc_641226:
cmp eax, 1
jne near ptr loc_6414e0
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
mov ecx, dword ptr [esi + 8]
cmp eax, 0D4h
mov eax, dword ptr [ecx]
jne short loc_6412a9
call dword ptr [eax + 010h]
cmp eax, 02CFh
je near ptr loc_6414e0
mov eax, dword ptr [esp + 084h]
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push eax
mov eax, dword ptr [esp + 080h]
push 1
push eax
call dword ptr [edx + 018h]
mov bl, al
test bl, bl
je short loc_641293
xor ecx, ecx
mov cl, byte ptr [esi + 020h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
call near ptr _ZN8CVehicle20ClearGettingOutFlagsEh
mov eax, dword ptr [esi + 0Ch]
mov dl, byte ptr [esi + 021h]
mov byte ptr [esi + 020h], 0
sub byte ptr [eax + 0485h], dl
mov byte ptr [esi + 021h], 0
loc_641293:
pop edi
mov al, bl
pop ebx
pop esi
mov ecx, dword ptr [esp + 060h]
mov dword ptr fs:[0], ecx
add esp, 06Ch
ret 0Ch
loc_6412a9:
call dword ptr [eax + 010h]
cmp eax, 0329h
mov edi, dword ptr [esp + 084h]
jne short loc_641323
test edi, edi
je short loc_641323
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 9
jne short loc_641323
mov ecx, edi
call near ptr sub_4abca0
test al, al
je short loc_641323
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esp + 07Ch]
mov eax, dword ptr [ecx]
push edi
push 1
push edx
call dword ptr [eax + 018h]
mov bl, al
test bl, bl
je short loc_64130d
mov ecx, dword ptr [esi + 0Ch]
xor eax, eax
mov al, byte ptr [esi + 020h]
push eax
call near ptr _ZN8CVehicle20ClearGettingOutFlagsEh
mov eax, dword ptr [esi + 0Ch]
mov cl, byte ptr [esi + 021h]
mov byte ptr [esi + 020h], 0
sub byte ptr [eax + 0485h], cl
mov byte ptr [esi + 021h], 0
loc_64130d:
pop edi
mov al, bl
pop ebx
pop esi
mov ecx, dword ptr [esp + 060h]
mov dword ptr fs:[0], ecx
add esp, 06Ch
ret 0Ch
loc_641323:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0CEh
jne short loc_64139f
test edi, edi
je short loc_64139f
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 9
jne short loc_64139f
mov ecx, edi
call near ptr sub_4abca0
test al, al
je short loc_64139f
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [esp + 07Ch]
mov edx, dword ptr [ecx]
push edi
push 1
push eax
call dword ptr [edx + 018h]
mov bl, al
test bl, bl
je near ptr loc_641293
xor ecx, ecx
mov cl, byte ptr [esi + 020h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
call near ptr _ZN8CVehicle20ClearGettingOutFlagsEh
mov eax, dword ptr [esi + 0Ch]
mov dl, byte ptr [esi + 021h]
mov byte ptr [esi + 020h], 0
sub byte ptr [eax + 0485h], dl
pop edi
mov al, bl
pop ebx
mov byte ptr [esi + 021h], 0
pop esi
mov ecx, dword ptr [esp + 060h]
mov dword ptr fs:[0], ecx
add esp, 06Ch
ret 0Ch
loc_64139f:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 032Eh
jne near ptr loc_6414f6
test edi, edi
je near ptr loc_6414e0
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 021h
je short loc_6413d6
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 042h
jne near ptr loc_6414f6
loc_6413d6:
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 021h
jne short loc_6413e6
mov byte ptr [esi + 030h], 1
loc_6413e6:
mov ecx, dword ptr [esi + 8]
mov ebx, dword ptr [esp + 07Ch]
mov eax, dword ptr [ecx]
push edi
push 1
push ebx
call dword ptr [eax + 018h]
test al, al
je near ptr loc_6414e0
movsx ecx, byte ptr [ebx + 0718h]
imul ecx, ecx, 01Ch
cmp dword ptr [ecx + ebx*1 + 05A0h], 02Eh
jne near ptr loc_6414a7
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 021h
jne near ptr loc_6414a7
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx]
call dword ptr [eax + 0DCh]
test eax, eax
jne short loc_6414a7
mov esi, dword ptr [esi + 0Ch]
cmp dword ptr [esi + 0594h], 4
jne short loc_641456
lea ecx, [esi + 044h]
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 041h
je short loc_64149d
loc_641456:
mov ecx, ebx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6414e0
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_64146d
add eax, 030h
jmp short loc_641470
loc_64146d:
lea eax, [ebx + 4]
loc_641470:
push 0
push 0
push 1
push 0
push 0
push 0
push 1
lea ecx, [esp + 0A0h]
push ecx
lea edx, [esp + 060h]
push edx
push 0C1200000h
push eax
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
jne short loc_6414e0
loc_64149d:
mov dword ptr [esp + 07Ch], 041000000h
jmp short loc_6414cb
loc_6414a7:
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 042h
jne short loc_6414e0
fld dword ptr [ebx + 04Ch]
fcomp dword ptr ds:[unk_858ee4]
fnstsw ax
test ah, 5
jp short loc_6414e0
mov dword ptr [esp + 07Ch], 041800000h
loc_6414cb:
mov ecx, dword ptr [esp + 07Ch]
mov edx, dword ptr [ebx + 018h]
push ecx
push 07Dh
push 0
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_6414e0:
pop edi
pop ebx
xor al, al
pop esi
mov ecx, dword ptr [esp + 060h]
mov dword ptr fs:[0], ecx
add esp, 06Ch
ret 0Ch
loc_6414f6:
test edi, edi
je short loc_6414e0
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 02CFh
jne short loc_6414e0
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [esp + 07Ch]
mov edx, dword ptr [ecx]
push edi
push 1
push eax
call dword ptr [edx + 018h]
mov ecx, dword ptr [esp + 06Ch]
pop edi
pop ebx
pop esi
mov dword ptr fs:[0], ecx
add esp, 06Ch
ret 0Ch
db 090h,090h,090h
.text ends
end
