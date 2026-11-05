.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern fZero:byte
extern sub_46f1e0:near
public ?createFirstSubTask@CTaskComplexMoveSeekEntity@@UAEPAVCTask@@PAVCPed@@@Z
public loc_46f6d1
public loc_46f6f0
public loc_46f71f
public loc_46f73c
public loc_46f73f
public loc_46f794
public loc_46f7cf
public loc_46f7e1
.text segment byte public use32 'CODE'
?createFirstSubTask@CTaskComplexMoveSeekEntity@@UAEPAVCTask@@PAVCPed@@@Z:
sub esp, 0Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 028h], ecx
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 030h], 1
mov eax, dword ptr [esi + 010h]
cmp eax, -1
je short loc_46f6d1
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 034h], edx
mov dword ptr [esi + 038h], eax
mov byte ptr [esi + 03Ch], 1
loc_46f6d1:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_46f6f0
mov eax, dword ptr [esp + 014h]
push eax
push 0DBh
mov ecx, esi
call near ptr sub_46f1e0
pop esi
add esp, 0Ch
ret 4
loc_46f6f0:
push edi
mov edi, dword ptr [esp + 018h]
mov ecx, dword ptr [edi + 046Ch]
test ch, 1
je short loc_46f71f
mov ecx, dword ptr [edi + 058Ch]
test ecx, ecx
je short loc_46f71f
push edi
push 02C0h
mov ecx, esi
call near ptr sub_46f1e0
pop edi
pop esi
add esp, 0Ch
ret 4
loc_46f71f:
mov edx, dword ptr [esi + 040h]
push ebp
lea ebp, [esp + 0Ch]
push ebp
lea ecx, [esi + 040h]
push eax
push edi
call dword ptr [edx]
mov eax, dword ptr [edi + 014h]
test eax, eax
pop ebp
je short loc_46f73c
add eax, 030h
jmp short loc_46f73f
loc_46f73c:
lea eax, [edi + 4]
loc_46f73f:
fld dword ptr [eax]
fsub dword ptr [esp + 8]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 0Ch]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fstp st(0)
fld dword ptr [esi + 018h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fcompp
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_46f794
mov al, byte ptr [esi + 048h]
fstp st(0)
or al, 4
push 1
mov ecx, edi
mov byte ptr [esi + 048h], al
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
push edi
push 0F4h
mov ecx, esi
call near ptr sub_46f1e0
pop edi
pop esi
add esp, 0Ch
ret 4
loc_46f794:
fld dword ptr [esi + 020h]
push edi
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_46f7e1
fld dword ptr [esi + 020h]
mov ecx, esi
fld st(0)
fmul st(0), st(1)
fxch st(1)
fxch st(2)
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_46f7cf
push 038Ah
call near ptr sub_46f1e0
pop edi
pop esi
add esp, 0Ch
ret 4
loc_46f7cf:
push 0387h
call near ptr sub_46f1e0
pop edi
pop esi
add esp, 0Ch
ret 4
loc_46f7e1:
push 038Ah
fstp st(0)
mov ecx, esi
call near ptr sub_46f1e0
pop edi
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
