.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN13CCarEnterExit18IsVehicleStealableERK8CVehicleRK4CPed:near
extern _ZN20CEventVehicleToStealC2EP8CVehicle:near
extern _ZN20CEventVehicleToStealD2Ev:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _eh_handler_66b4f0:near
extern _rand:near
extern unk_858c7c:byte
extern unk_858cc4:byte
public sub_66b4f0
public loc_66b530
public loc_66b557
public loc_66b563
public loc_66b566
public loc_66b5a1
public loc_66b5a3
public loc_66b61e
.text segment byte public use32 'CODE'
sub_66b4f0:
push -1
push offset _eh_handler_66b4f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 018h
push ebx
mov ebx, dword ptr [esp + 02Ch]
push ebp
mov ebp, dword ptr [ebx + 047Ch]
push edi
xor edi, edi
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 034h], edi
mov dword ptr [esp + 0Ch], 07F7FFFFFh
push esi
jmp short loc_66b530
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_66b530:
mov esi, dword ptr [ebp + edi*4 + 0E0h]
inc edi
test esi, esi
je short loc_66b5a3
push ebx
push esi
call near ptr _ZN13CCarEnterExit18IsVehicleStealableERK8CVehicleRK4CPed
add esp, 8
test al, al
je short loc_66b5a3
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_66b557
lea ecx, [esi + 4]
loc_66b557:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_66b563
add eax, 030h
jmp short loc_66b566
loc_66b563:
lea eax, [ebx + 4]
loc_66b566:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_66b5a1
fstp dword ptr [esp + 010h]
mov dword ptr [esp + 038h], esi
jmp short loc_66b5a3
loc_66b5a1:
fstp st(0)
loc_66b5a3:
cmp edi, 010h
jl short loc_66b530
mov eax, dword ptr [esp + 038h]
test eax, eax
pop esi
je short loc_66b61e
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, dword ptr [esp + 010h]
add eax, 07530h
mov dword ptr [ecx + 034h], eax
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp short loc_66b61e
mov edx, dword ptr [esp + 034h]
push edx
lea ecx, [esp + 018h]
call near ptr _ZN20CEventVehicleToStealC2EP8CVehicle
mov eax, dword ptr [ebx + 047Ch]
push 0
lea ecx, [esp + 018h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 034h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 014h]
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
call near ptr _ZN20CEventVehicleToStealD2Ev
loc_66b61e:
mov ecx, dword ptr [esp + 024h]
pop edi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
