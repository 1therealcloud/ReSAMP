.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Magnitude:near
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb:near
extern _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN18CTaskComplexWanderC2Eih:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN23CTaskComplexUseSwatRopeC2EiP5CHeli:near
extern _ZN5CTasknwEj:near
extern _ZN6CRopes12RegisterRopeEjj7CVectorbhbP9CPhysicali:near
extern _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _eh_handler_6c69c0:near
extern _rand:near
extern _vectorOpPlus:near
extern fZero:byte
extern random:near
extern sub_6c4760:near
extern unk_858b1c:byte
extern unk_858b40:byte
extern unk_858fa0:byte
extern unk_8e6314:byte
public _ZN5CHeli12SendDownSwatEv
public loc_6c69f3
public loc_6c69f6
public loc_6c6a4b
public loc_6c6afe
public loc_6c6b01
public loc_6c6b41
public loc_6c6b89
public loc_6c6c04
public loc_6c6c06
public loc_6c6c3e
public loc_6c6c40
public loc_6c6c84
public loc_6c6c86
public loc_6c6cf6
public loc_6c6d0a
public loc_6c6d0c
.text segment byte public use32 'CODE'
_ZN5CHeli12SendDownSwatEv:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_6c69c0
push eax
mov dword ptr fs:[0], esp
sub esp, 080h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 041Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
push edi
je short loc_6c69f3
lea eax, [ecx + 030h]
jmp short loc_6c69f6
loc_6c69f3:
add eax, 4
loc_6c69f6:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 02Ch], eax
mov al, byte ptr [esi + 09B9h]
test al, al
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 028h], edx
je near ptr loc_6c6d0a
mov eax, dword ptr [esi + 040h]
test ah, 1
jne near ptr loc_6c6d0a
cmp byte ptr ds:[unk_8e6314], 1
jne near ptr loc_6c6d0a
call near ptr _rand
test al, 07Fh
jne near ptr loc_6c6d0a
mov edi, dword ptr [esi + 014h]
test edi, edi
lea eax, [edi + 030h]
jne short loc_6c6a4b
lea eax, [esi + 4]
loc_6c6a4b:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 02Ch]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 028h]
fld dword ptr [eax]
fsub dword ptr [esp + 024h]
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
fsqrt
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 041h
je near ptr loc_6c6d0a
lea ecx, [esi + 044h]
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
je near ptr loc_6c6d0a
push edi
lea ecx, [esp + 04Ch]
call near ptr _ZN7CMatrixC2ERKS_
movzx ecx, byte ptr [esi + 09B9h]
dec ecx
push ecx
lea edx, [esp + 034h]
push edx
mov ecx, esi
mov dword ptr [esp + 0A0h], 0
call near ptr sub_6c4760
push eax
lea eax, [esp + 04Ch]
push eax
lea ecx, [esp + 044h]
push ecx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov dword ptr [esp + 024h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 028h], ecx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [esi + 014h]
add esp, 0Ch
test eax, eax
mov dword ptr [esp + 020h], edx
je short loc_6c6afe
add eax, 030h
jmp short loc_6c6b01
loc_6c6afe:
lea eax, [esi + 4]
loc_6c6b01:
push eax
lea ecx, [esp + 01Ch]
call near ptr _vectorOpPlus
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 018h]
push 0
push 0
push eax
push ecx
push edx
call near ptr _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 040h]
add esp, 014h
fsub dword ptr [esp + 010h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6c6b41
fchs
loc_6c6b41:
fcomp dword ptr ds:[unk_858fa0]
fnstsw ax
test ah, 5
jp near ptr loc_6c6cf6
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
push 0
push 0
lea eax, [esp + 01Ch]
push eax
mov eax, dword ptr [esp + 024h]
push ecx
push edx
push eax
call near ptr _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_
add esp, 018h
test al, al
je short loc_6c6b89
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_6c6cf6
loc_6c6b89:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
push 04E20h
push 0
push 0
push 0
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 040h]
mov dword ptr [ecx + 4], eax
movzx eax, byte ptr [esi + 09B9h]
mov dword ptr [ecx + 8], edx
lea ecx, [eax + esi*1 - 1]
push 8
push ecx
call near ptr _ZN6CRopes12RegisterRopeEjj7CVectorbhbP9CPhysicali
add esp, 028h
test eax, eax
jl near ptr loc_6c6cf6
push 1
lea edx, [esp + 01Ch]
push edx
push 3
push 6
call near ptr _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb
push 040h
mov edi, eax
call near ptr _ZN5CTasknwEj
add esp, 014h
mov dword ptr [esp + 010h], eax
test eax, eax
mov byte ptr [esp + 098h], 1
je short loc_6c6c04
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov ebp, eax
jmp short loc_6c6c06
loc_6c6c04:
xor ebp, ebp
loc_6c6c06:
push 01Ch
mov byte ptr [esp + 09Ch], 0
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov byte ptr [esp + 098h], 2
je short loc_6c6c3e
movzx ecx, byte ptr [esi + 09B9h]
lea edx, [ecx + esi*1 - 1]
push esi
push edx
mov ecx, eax
call near ptr _ZN23CTaskComplexUseSwatRopeC2EiP5CHeli
jmp short loc_6c6c40
loc_6c6c3e:
xor eax, eax
loc_6c6c40:
push eax
mov ecx, ebp
mov byte ptr [esp + 09Ch], 0
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 050h
call near ptr _ZN5CTasknwEj
mov ebx, eax
add esp, 4
mov dword ptr [esp + 010h], ebx
test ebx, ebx
mov byte ptr [esp + 098h], 3
je short loc_6c6c84
push 8
push 0
call near ptr random
add esp, 8
push eax
push 4
mov ecx, ebx
call near ptr _ZN18CTaskComplexWanderC2Eih
jmp short loc_6c6c86
loc_6c6c84:
xor eax, eax
loc_6c6c86:
push eax
mov ecx, ebp
mov byte ptr [esp + 09Ch], 0
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov eax, dword ptr [edi + 047Ch]
push 0
push 3
push ebp
lea ecx, [eax + 4]
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
and dword ptr [edi + 01Ch], 0FFFFFFFEh
mov al, byte ptr [esi + 09B9h]
dec al
mov byte ptr [esi + 09B9h], al
movzx eax, al
push 040800000h
push 098h
mov byte ptr [eax + esi*1 + 09BAh], 0AAh
mov ecx, dword ptr [edi + 018h]
push 0
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
lea ecx, [esp + 048h]
mov dword ptr [esp + 098h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov al, 1
jmp short loc_6c6d0c
loc_6c6cf6:
lea ecx, [esp + 048h]
mov dword ptr [esp + 098h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_6c6d0a:
xor al, al
loc_6c6d0c:
mov ecx, dword ptr [esp + 090h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 08Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
