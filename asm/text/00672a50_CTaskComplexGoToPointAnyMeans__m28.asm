.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CCarEnterExit18IsVehicleStealableERK8CVehicleRK4CPed:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern dummy_5FFEE0:near
extern sub_6705d0:near
extern unk_86fd04:byte
public CTaskComplexGoToPointAnyMeans__m28
public loc_672a93
public loc_672a9e
public loc_672ab2
public loc_672af2
public loc_672b02
public loc_672b05
public loc_672b93
public loc_672b9f
.text segment byte public use32 'CODE'
CTaskComplexGoToPointAnyMeans__m28:
push ecx
push ebx
push ebp
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 8]
mov eax, dword ptr [edi]
mov ecx, edi
mov dword ptr [esp + 010h], edi
call dword ptr [eax + 010h]
cmp eax, 038Ah
jne near ptr loc_672b9f
cmp dword ptr [esi + 024h], -1
mov ebp, 0BB8h
mov bl, 1
je short loc_672a93
mov al, byte ptr [esi + 030h]
test al, al
jne short loc_672a9e
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 028h], ecx
mov dword ptr [esi + 02Ch], ebp
mov byte ptr [esi + 030h], bl
loc_672a93:
mov al, byte ptr [esi + 030h]
test al, al
je short loc_672af2
test al, al
je short loc_672af2
loc_672a9e:
mov al, byte ptr [esi + 031h]
test al, al
je short loc_672ab2
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 028h], edx
mov byte ptr [esi + 031h], 0
loc_672ab2:
mov eax, dword ptr [esi + 02Ch]
mov edx, dword ptr [esi + 028h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, edx
cmp ecx, eax
sbb al, al
inc al
test al, al
je short loc_672af2
mov ecx, dword ptr [esp + 018h]
push ecx
push 0340h
mov ecx, esi
call near ptr sub_6705d0
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
pop edi
mov dword ptr [esi + 02Ch], ebp
mov byte ptr [esi + 030h], bl
mov dword ptr [esi + 028h], edx
pop esi
pop ebp
pop ebx
pop ecx
ret 4
loc_672af2:
mov ebp, dword ptr [esp + 018h]
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_672b02
add eax, 030h
jmp short loc_672b05
loc_672b02:
lea eax, [ebp + 4]
loc_672b05:
fld dword ptr [eax]
fsub dword ptr [esi + 0Ch]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 010h]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr ds:[unk_86fd04]
fmul dword ptr ds:[unk_86fd04]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_672b9f
mov eax, dword ptr [ebp + 047Ch]
lea ecx, [eax + 0D4h]
call near ptr dummy_5FFEE0
mov ebx, eax
test ebx, ebx
je short loc_672b9f
mov eax, dword ptr [esi + 020h]
cmp ebx, eax
lea edi, [esi + 020h]
je short loc_672b93
push ebp
push ebx
call near ptr _ZN13CCarEnterExit18IsVehicleStealableERK8CVehicleRK4CPed
add esp, 8
test al, al
je short loc_672b93
push ebp
push 02BDh
mov ecx, esi
mov dword ptr [edi], ebx
call near ptr sub_6705d0
mov ecx, dword ptr [edi]
push edi
mov esi, eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
pop ecx
ret 4
loc_672b93:
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 4
loc_672b9f:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
