.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern fZero:byte
extern sub_665270:near
public CTask_86FBB4__m24
public loc_665631
public loc_665650
public loc_66567f
public loc_66569c
public loc_66569f
public loc_6656f4
public loc_66572f
public loc_665741
.text segment byte public use32 'CODE'
CTask_86FBB4__m24:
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
je short loc_665631
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 034h], edx
mov dword ptr [esi + 038h], eax
mov byte ptr [esi + 03Ch], 1
loc_665631:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_665650
mov eax, dword ptr [esp + 014h]
push eax
push 0DBh
mov ecx, esi
call near ptr sub_665270
pop esi
add esp, 0Ch
ret 4
loc_665650:
push edi
mov edi, dword ptr [esp + 018h]
mov ecx, dword ptr [edi + 046Ch]
test ch, 1
je short loc_66567f
mov ecx, dword ptr [edi + 058Ch]
test ecx, ecx
je short loc_66567f
push edi
push 02C0h
mov ecx, esi
call near ptr sub_665270
pop edi
pop esi
add esp, 0Ch
ret 4
loc_66567f:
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
je short loc_66569c
add eax, 030h
jmp short loc_66569f
loc_66569c:
lea eax, [edi + 4]
loc_66569f:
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
jp short loc_6656f4
mov al, byte ptr [esi + 054h]
fstp st(0)
or al, 4
push 1
mov ecx, edi
mov byte ptr [esi + 054h], al
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
push edi
push 0F4h
mov ecx, esi
call near ptr sub_665270
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6656f4:
fld dword ptr [esi + 020h]
push edi
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_665741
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
jne short loc_66572f
push 038Ah
call near ptr sub_665270
pop edi
pop esi
add esp, 0Ch
ret 4
loc_66572f:
push 0387h
call near ptr sub_665270
pop edi
pop esi
add esp, 0Ch
ret 4
loc_665741:
push 038Ah
fstp st(0)
mov ecx, esi
call near ptr sub_665270
pop edi
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
