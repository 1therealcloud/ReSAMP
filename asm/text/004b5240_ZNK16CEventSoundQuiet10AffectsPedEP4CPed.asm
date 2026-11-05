.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__OperatorMinus:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern dummy_4B8CA0:near
extern fOne:byte
extern sub_4b2850:near
extern unk_858b3c:byte
extern unk_858ca4:byte
public _ZNK16CEventSoundQuiet10AffectsPedEP4CPed
public loc_4b5278
public loc_4b527b
public loc_4b5296
public loc_4b52a0
public loc_4b5314
public loc_4b5320
public loc_4b5323
public loc_4b5349
.text segment byte public use32 'CODE'
_ZNK16CEventSoundQuiet10AffectsPedEP4CPed:
sub esp, 0Ch
push ebx
push edi
mov edi, dword ptr [esp + 018h]
mov ebx, ecx
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_4b5296
mov ecx, edi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_4b5296
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 028h]
test eax, eax
je short loc_4b5296
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_4b5278
add eax, 030h
jmp short loc_4b527b
loc_4b5278:
lea eax, [edi + 4]
loc_4b527b:
push eax
push 0
mov ecx, ebx
call near ptr sub_4b2850
fst dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_858ca4]
fnstsw ax
test ah, 5
jp short loc_4b52a0
loc_4b5296:
pop edi
xor al, al
pop ebx
add esp, 0Ch
ret 4
loc_4b52a0:
mov eax, dword ptr [edi + 047Ch]
push esi
lea ecx, [eax + 038h]
call near ptr dummy_4B8CA0
mov esi, eax
test esi, esi
je near ptr loc_4b5349
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 03Eh
jne near ptr loc_4b5349
mov eax, dword ptr [esi]
push ebp
mov ecx, esi
call dword ptr [eax + 028h]
mov edx, dword ptr [ebx]
mov ecx, ebx
mov ebp, eax
call dword ptr [edx + 028h]
cmp ebp, eax
pop ebp
jne short loc_4b5349
lea eax, [esi + 020h]
push eax
lea ecx, [ebx + 020h]
push ecx
lea ecx, [esp + 014h]
call near ptr CVector__OperatorMinus
mov edx, dword ptr [ebx + 01Ch]
sub edx, dword ptr [esi + 01Ch]
cmp edx, 07D0h
jl short loc_4b5314
lea ecx, [esp + 0Ch]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_4b5349
loc_4b5314:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_4b5320
lea edi, [eax + 030h]
jmp short loc_4b5323
loc_4b5320:
add edi, 4
loc_4b5323:
push edi
push 0
mov ecx, esi
call near ptr sub_4b2850
fsubr dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 5
jp short loc_4b5349
pop esi
pop edi
xor al, al
pop ebx
add esp, 0Ch
ret 4
loc_4b5349:
pop esi
pop edi
mov al, 1
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
