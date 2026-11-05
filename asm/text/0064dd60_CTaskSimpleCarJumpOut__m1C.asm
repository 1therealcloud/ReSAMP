.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEntity__SetHeading:near
extern CPlaceable__GetRotation:near
extern _Pi:byte
extern _ZN14CDamageManager13SetDoorStatusEij:near
extern _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed:near
extern _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib:near
extern _ZN23CTaskSimpleCarSetPedOutD2Ev:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZNK14CDamageManager13GetDoorStatusEi:near
extern __CIpow:near
extern _eh_handler_64dd60:near
extern fZero:byte
extern sub_647690:near
extern sub_64bf00:near
extern sub_64f680:near
extern unk_858ca8:byte
extern unk_858f9c:byte
extern unk_8631d0:byte
extern unk_86ec48:byte
extern unk_86f0e0:byte
extern unk_86f0e8:byte
public CTaskSimpleCarJumpOut__m1C
public loc_64ddc0
public loc_64ddda
public loc_64de03
public loc_64de30
public loc_64de4c
public loc_64de71
public loc_64de9f
public loc_64dea7
public loc_64df1d
public loc_64df22
public loc_64dfb0
public loc_64dfd6
public loc_64dffd
public loc_64e033
public loc_64e049
.text segment byte public use32 'CODE'
CTaskSimpleCarJumpOut__m1C:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_64dd60
push eax
mov dword ptr fs:[0], esp
sub esp, 01Ch
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
test al, al
push edi
jne near ptr loc_64e049
mov edx, dword ptr [esi + 010h]
test edx, edx
je near ptr loc_64e049
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
mov edi, dword ptr [esp + 038h]
je short loc_64ddda
fld dword ptr [ecx + 020h]
fcomp dword ptr ds:[unk_86f0e8]
fnstsw ax
test ah, 5
jp short loc_64ddc0
cmp dword ptr [edx + 0590h], 9
je short loc_64ddda
cmp dword ptr [edx + 0594h], 2
je short loc_64ddda
loc_64ddc0:
fld dword ptr [ecx + 020h]
fcomp dword ptr ds:[unk_8631d0]
fnstsw ax
test ah, 5
jp short loc_64de03
mov eax, dword ptr [edx + 0590h]
test eax, eax
jne short loc_64de03
loc_64ddda:
fld qword ptr ds:[unk_86f0e0]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fmul dword ptr [esi + 014h]
fst dword ptr [esi + 014h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fadd dword ptr [edi + 04DCh]
fstp dword ptr [edi + 04DCh]
loc_64de03:
mov eax, dword ptr [edi + 046Ch]
test ah, 1
jne short loc_64de4c
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_64de30
mov ecx, dword ptr [eax + 0590h]
test ecx, ecx
jne short loc_64de30
or dword ptr [edi + 0528h], 8
or dword ptr [edi + 0474h], 0100000h
loc_64de30:
mov eax, dword ptr [esi + 0Ch]
pop edi
test eax, eax
pop esi
sete al
pop ebx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr fs:[0], ecx
add esp, 028h
ret 4
loc_64de4c:
mov ebx, dword ptr [esi + 0Ch]
test ebx, ebx
jne short loc_64de71
push edi
mov ecx, esi
call near ptr sub_64bf00
pop edi
pop esi
xor al, al
pop ebx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr fs:[0], ecx
add esp, 028h
ret 4
loc_64de71:
mov ecx, dword ptr [esi + 010h]
fld dword ptr ds:[unk_858ca8]
mov edx, dword ptr [ecx + 0590h]
cmp edx, 9
je short loc_64de9f
mov eax, dword ptr [ecx + 0594h]
cmp eax, 2
je short loc_64de9f
cmp eax, 4
jne short loc_64dea7
fstp st(0)
fld dword ptr ds:[unk_86ec48]
jmp short loc_64dea7
loc_64de9f:
fstp st(0)
fld dword ptr ds:[unk_858f9c]
loc_64dea7:
fcomp dword ptr [ebx + 020h]
fnstsw ax
test ah, 5
jp near ptr loc_64dffd
mov eax, dword ptr [esi + 018h]
push 1
push eax
push ecx
lea ecx, [esp + 01Ch]
call near ptr _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib
mov cl, byte ptr [esi + 01Ch]
mov dl, byte ptr [esi + 01Dh]
mov byte ptr [esp + 024h], cl
push edi
lea ecx, [esp + 014h]
mov dword ptr [esp + 034h], 0
mov byte ptr [esp + 029h], dl
call near ptr _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed
push edi
call near ptr sub_64f680
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 028h]
add esp, 4
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_64df1d
call near ptr CPlaceable__GetRotation
fadd dword ptr ds:[_Pi]
push ecx
fstp dword ptr [esp]
call near ptr _ZN8CGeneral16LimitRadianAngleEf
add esp, 4
jmp short loc_64df22
loc_64df1d:
call near ptr CPlaceable__GetRotation
loc_64df22:
fstp dword ptr [edi + 055Ch]
mov ecx, edi
fld dword ptr [edi + 055Ch]
fst dword ptr [esp + 038h]
mov eax, dword ptr [esp + 038h]
push eax
fstp dword ptr [edi + 0558h]
call near ptr CEntity__SetHeading
mov eax, dword ptr [esi + 010h]
mov edx, dword ptr [eax + 044h]
add eax, 044h
lea ecx, [edi + 044h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [edi + 0470h]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esi + 010h]
or edx, 080000000h
mov dword ptr [edi + 0128h], ecx
mov dword ptr [edi + 0470h], edx
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 0590h]
test ecx, ecx
jne short loc_64dfd6
mov edx, dword ptr [esi + 018h]
push edx
lea ecx, [eax + 05A0h]
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
test eax, eax
je short loc_64dfb0
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [esi + 010h]
push eax
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
cmp eax, 2
jne short loc_64dfd6
loc_64dfb0:
mov ecx, dword ptr [esi + 018h]
push ecx
mov ecx, dword ptr [esi + 010h]
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
mov edx, dword ptr [esi + 018h]
mov ecx, dword ptr [esi + 010h]
inc eax
push eax
push edx
add ecx, 05A0h
call near ptr _ZN14CDamageManager13SetDoorStatusEij
loc_64dfd6:
lea ecx, [esp + 010h]
mov dword ptr [esp + 030h], 0FFFFFFFFh
call near ptr _ZN23CTaskSimpleCarSetPedOutD2Ev
pop edi
pop esi
xor al, al
pop ebx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr fs:[0], ecx
add esp, 028h
ret 4
loc_64dffd:
test edx, edx
jne short loc_64e033
lea eax, [esp + 038h]
push eax
lea ecx, [esp + 010h]
push ecx
mov ecx, esi
call near ptr sub_647690
mov eax, dword ptr [esi + 0Ch]
fld dword ptr [eax + 020h]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [esp + 038h]
mov edx, dword ptr [ecx]
push ecx
fstp dword ptr [esp]
push eax
mov eax, dword ptr [esp + 014h]
push eax
mov eax, dword ptr [esi + 018h]
push eax
push edi
call dword ptr [edx + 070h]
loc_64e033:
pop edi
pop esi
xor al, al
pop ebx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr fs:[0], ecx
add esp, 028h
ret 4
loc_64e049:
mov ecx, dword ptr [esp + 028h]
pop edi
pop esi
mov al, 1
pop ebx
mov dword ptr fs:[0], ecx
add esp, 028h
ret 4
db 090h
.text ends
end
