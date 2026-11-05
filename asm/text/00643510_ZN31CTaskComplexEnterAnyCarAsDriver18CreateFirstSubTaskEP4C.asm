.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexEnterCar__CTaskComplexEnterCar:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN13CCarEnterExit18IsVehicleStealableERK8CVehicleRK4CPed:near
extern _ZN5CTasknwEj:near
extern _ZTV15CTaskSimpleNone:byte
extern __vt__CTask_86EAAC:byte
extern _eh_handler_643510:near
extern dummy_5FFEE0:near
public _ZN31CTaskComplexEnterAnyCarAsDriver18CreateFirstSubTaskEP4CPed
public loc_64359b
public loc_6435b4
public loc_6435cc
public loc_6435d8
public loc_6435db
public loc_64362a
public loc_643685
public loc_6436c4
public loc_6436c6
.text segment byte public use32 'CODE'
_ZN31CTaskComplexEnterAnyCarAsDriver18CreateFirstSubTaskEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_643510
push eax
mov dword ptr fs:[0], esp
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 01Ch]
mov eax, dword ptr [ebx + 047Ch]
push esi
push edi
lea ecx, [eax + 0D4h]
call near ptr dummy_5FFEE0
mov edi, eax
test edi, edi
je short loc_64359b
push ebx
push edi
call near ptr _ZN13CCarEnterExit18IsVehicleStealableERK8CVehicleRK4CPed
add esp, 8
test al, al
je short loc_64359b
push 050h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 024h], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 01Ch], eax
je near ptr loc_6436c6
push eax
push eax
push eax
push 1
push edi
mov ecx, esi
call near ptr CTaskComplexEnterCar__CTaskComplexEnterCar
pop edi
mov dword ptr [esi], offset __vt__CTask_86EAAC
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
add esp, 014h
ret 4
loc_64359b:
push ebp
mov ebp, dword ptr [ebx + 047Ch]
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 010h], 07F7FFFFFh
xor edi, edi
loc_6435b4:
mov esi, dword ptr [ebp + edi*4 + 0E0h]
test esi, esi
je short loc_64362a
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_6435cc
lea ecx, [esi + 4]
loc_6435cc:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_6435d8
add eax, 030h
jmp short loc_6435db
loc_6435d8:
lea eax, [ebx + 4]
loc_6435db:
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
fst dword ptr [esp + 014h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_64362a
push ebx
push esi
call near ptr _ZN13CCarEnterExit18IsVehicleStealableERK8CVehicleRK4CPed
add esp, 8
test al, al
je short loc_64362a
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 028h], esi
loc_64362a:
inc edi
cmp edi, 010h
jl short loc_6435b4
mov eax, dword ptr [esp + 028h]
test eax, eax
pop ebp
je short loc_643685
push 050h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 010h], esi
test esi, esi
mov dword ptr [esp + 01Ch], 1
je short loc_6436c4
mov ecx, dword ptr [esp + 024h]
push 0
push 0
push 0
push 1
push ecx
mov ecx, esi
call near ptr CTaskComplexEnterCar__CTaskComplexEnterCar
pop edi
mov dword ptr [esi], offset __vt__CTask_86EAAC
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
add esp, 014h
ret 4
loc_643685:
push 8
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 024h], esi
test esi, esi
mov dword ptr [esp + 01Ch], 2
je short loc_6436c4
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
pop edi
mov dword ptr [esi], offset _ZTV15CTaskSimpleNone
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
add esp, 014h
ret 4
loc_6436c4:
xor eax, eax
loc_6436c6:
mov ecx, dword ptr [esp + 014h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 014h
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
