.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleScratchHead@@QAE@XZ:near
extern CVector__MagnitudeSqr:near
extern CVector__OperatorMinus:near
extern _Z16FindPlayerWantedi:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN20CEventVehicleToStealC2EP8CVehicle:near
extern _ZN20CEventVehicleToStealD2Ev:near
extern _ZN25CTaskComplexPolicePursuit14PersistPursuitEP4CPed:near
extern _ZN4CPed16SetCurrentWeaponE11eWeaponType:near
extern _ZN5CTasknwEj:near
extern _ZNK25CTaskComplexPolicePursuit13CreateSubTaskEiP4CPed:near
extern _eh_handler_690920:near
extern sub_68bad0:near
extern unk_858fe8:byte
public _ZN25CTaskComplexPolicePursuit14ControlSubTaskEP4CPed
public loc_69098f
public loc_6909ac
public loc_6909de
public loc_6909eb
public loc_6909f7
public loc_6909fa
public loc_690a22
public loc_690a29
public loc_690a2e
public loc_690a45
public loc_690a4d
public loc_690ac3
public loc_690ac5
public loc_690ada
public loc_690ae5
public loc_690ae7
.text segment byte public use32 'CODE'
_ZN25CTaskComplexPolicePursuit14ControlSubTaskEP4CPed:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_690920
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push ebx
push ebp
push esi
push edi
push -1
mov ebp, ecx
mov edi, 0C8h
call near ptr _Z16FindPlayerWantedi
mov esi, dword ptr [esp + 034h]
add esp, 4
push esi
mov ecx, ebp
mov ebx, eax
call near ptr _ZN25CTaskComplexPolicePursuit14PersistPursuitEP4CPed
test al, al
jne near ptr loc_690a2e
test byte ptr [ebp + 0Ch], 1
je short loc_6909ac
test dword ptr [esi + 046Ch], 0200000h
je short loc_69098f
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
lea eax, [eax + esi*1 + 05A0h]
test eax, eax
je short loc_69098f
cmp dword ptr [eax], 016h
je short loc_6909ac
loc_69098f:
push 016h
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
or dword ptr [esi + 046Ch], 0200000h
mov edi, 044Dh
jmp near ptr loc_690a2e
loc_6909ac:
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 044Dh
jne short loc_690a2e
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne short loc_690a29
mov ecx, dword ptr [esi + 058Ch]
test ecx, ecx
je short loc_690a22
mov eax, dword ptr [ebx + 02Ch]
test eax, eax
jne short loc_6909de
mov edi, 02BDh
jmp short loc_690a2e
loc_6909de:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_6909eb
lea edx, [esi + 4]
loc_6909eb:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_6909f7
add eax, 030h
jmp short loc_6909fa
loc_6909f7:
lea eax, [ecx + 4]
loc_6909fa:
push edx
push eax
lea ecx, [esp + 018h]
call near ptr CVector__OperatorMinus
lea ecx, [esp + 010h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 5
jp short loc_690a22
mov edi, 038Bh
jmp short loc_690a2e
loc_690a22:
mov edi, 0CBh
jmp short loc_690a2e
loc_690a29:
mov edi, 0516h
loc_690a2e:
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 044Dh
je short loc_690a45
cmp edi, 044Dh
jne short loc_690a4d
loc_690a45:
push esi
mov ecx, ebp
call near ptr sub_68bad0
loc_690a4d:
cmp edi, 0C8h
mov ebx, dword ptr [ebp + 8]
je near ptr loc_690ae5
mov edx, dword ptr [ebx]
push 0
push 1
push esi
mov ecx, ebx
call dword ptr [edx + 018h]
test al, al
je short loc_690ae5
cmp edi, 02BDh
jne short loc_690ada
mov eax, dword ptr [esi + 058Ch]
push eax
lea ecx, [esp + 014h]
call near ptr _ZN20CEventVehicleToStealC2EP8CVehicle
mov esi, dword ptr [esi + 047Ch]
push 0
lea ecx, [esp + 014h]
push ecx
lea ecx, [esi + 068h]
mov dword ptr [esp + 030h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov byte ptr [esp + 028h], 2
je short loc_690ac3
mov ecx, eax
call near ptr ??0CTaskSimpleScratchHead@@QAE@XZ
mov esi, eax
jmp short loc_690ac5
loc_690ac3:
xor esi, esi
loc_690ac5:
lea ecx, [esp + 010h]
mov dword ptr [esp + 028h], 0FFFFFFFFh
call near ptr _ZN20CEventVehicleToStealD2Ev
mov eax, esi
jmp short loc_690ae7
loc_690ada:
push esi
push edi
mov ecx, ebp
call near ptr _ZNK25CTaskComplexPolicePursuit13CreateSubTaskEiP4CPed
jmp short loc_690ae7
loc_690ae5:
mov eax, ebx
loc_690ae7:
mov ecx, dword ptr [esp + 020h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
db 090h,090h,090h,090h
.text ends
end
