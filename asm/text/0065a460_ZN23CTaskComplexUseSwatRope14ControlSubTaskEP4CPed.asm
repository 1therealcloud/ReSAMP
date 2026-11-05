.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__SetPositionVector:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZNK23CTaskComplexUseSwatRope13CreateSubTaskEiP4CPed:near
extern fZero:byte
extern sub_555e40:near
extern sub_616920:near
extern unk_86f44c:byte
extern unk_86f450:byte
extern unk_86f454:byte
extern unk_86f458:byte
public _ZN23CTaskComplexUseSwatRope14ControlSubTaskEP4CPed
public loc_65a498
public loc_65a4fa
public loc_65a518
public loc_65a524
public loc_65a527
public loc_65a554
public loc_65a557
public loc_65a5f2
public loc_65a5f4
public loc_65a612
.text segment byte public use32 'CODE'
_ZN23CTaskComplexUseSwatRope14ControlSubTaskEP4CPed:
sub esp, 018h
push esi
mov esi, dword ptr [esp + 020h]
push edi
mov edi, ecx
test byte ptr [edi + 014h], 1
je near ptr loc_65a4fa
mov eax, dword ptr [edi + 018h]
test eax, eax
je short loc_65a498
cmp byte ptr [eax + 03BAh], 03Ah
je short loc_65a498
fld dword ptr [eax + 04C0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_65a4fa
loc_65a498:
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
push 0
push 1
push esi
call dword ptr [eax + 018h]
test al, al
je short loc_65a4fa
mov ecx, dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 046Ch]
or ecx, 1
mov dword ptr [esi + 01Ch], ecx
and eax, 0FFFFFFFEh
mov dword ptr [esi + 046Ch], eax
add esi, 044h
mov dword ptr [esp + 8], 0
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], ecx
mov dword ptr [esp + 0Ch], 0
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi + 4], edx
mov dword ptr [esi + 8], eax
pop edi
xor eax, eax
pop esi
add esp, 018h
ret 4
loc_65a4fa:
push ebp
mov ebp, dword ptr [edi + 8]
mov edx, dword ptr [ebp]
mov ecx, ebp
call dword ptr [edx + 010h]
cmp eax, 0CAh
je short loc_65a518
cmp eax, 01A7h
jne near ptr loc_65a612
loc_65a518:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_65a524
add eax, 030h
jmp short loc_65a527
loc_65a524:
lea eax, [esi + 4]
loc_65a527:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 0Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 010h], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 0Ch]
push ecx
mov dword ptr [esp + 018h], eax
call near ptr sub_616920
mov eax, dword ptr [esi + 014h]
add esp, 4
test eax, eax
je short loc_65a554
add eax, 030h
jmp short loc_65a557
loc_65a554:
lea eax, [esi + 4]
loc_65a557:
fld dword ptr [eax + 8]
push 0
fsub dword ptr ds:[unk_86f44c]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jnp near ptr loc_65a5f4
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov edx, dword ptr [edi + 0Ch]
fmul dword ptr ds:[unk_86f450]
lea eax, [esp + 01Ch]
push eax
fadd dword ptr [edi + 010h]
fst dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
fstp dword ptr [edi + 010h]
push ecx
push edx
call near ptr sub_555e40
add esp, 010h
test al, al
je short loc_65a5f2
lea eax, [esp + 018h]
push eax
mov ecx, esi
call near ptr CPlaceable__SetPositionVector
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_86f458]
push 0
push 0
push 0
fadd dword ptr [esi + 0558h]
push 03F800000h
push 0
push 0B1h
fstp dword ptr [esi + 055Ch]
mov ecx, dword ptr ds:[unk_86f454]
mov dword ptr [esi + 04Ch], ecx
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
mov eax, ebp
pop ebp
pop edi
pop esi
add esp, 018h
ret 4
loc_65a5f2:
push 0
loc_65a5f4:
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [ecx]
push 1
push esi
call dword ptr [edx + 018h]
test al, al
je short loc_65a612
push esi
mov ecx, edi
push 0C8h
call near ptr _ZNK23CTaskComplexUseSwatRope13CreateSubTaskEiP4CPed
mov ebp, eax
loc_65a612:
mov eax, ebp
pop ebp
pop edi
pop esi
add esp, 018h
ret 4
db 090h,090h,090h
.text ends
end
