.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _packAnimationFrameRotation:near
extern _unpackAnimationFrameRotation:near
extern fZero:byte
extern sub_4d00e0:near
public sub_4d0350
public loc_4d037f
public loc_4d0388
public loc_4d03a2
public loc_4d03ab
public loc_4d043d
public loc_4d0496
.text segment byte public use32 'CODE'
sub_4d0350:
sub esp, 030h
push edi
mov edi, ecx
mov eax, dword ptr [edi + 010h]
test byte ptr [eax + 4], 1
je near ptr loc_4d0496
mov dl, byte ptr [eax + 4]
movsx ecx, word ptr [edi + 0Ah]
shr dl, 1
test dl, 1
push ebp
push esi
je short loc_4d037f
mov edx, dword ptr [eax + 8]
shl ecx, 4
add ecx, edx
mov ebp, ecx
jmp short loc_4d0388
loc_4d037f:
mov edx, dword ptr [eax + 8]
lea ecx, [ecx + ecx*4]
lea ebp, [edx + ecx*2]
loc_4d0388:
mov dl, byte ptr [eax + 4]
movsx ecx, word ptr [edi + 8]
shr dl, 1
test dl, 1
je short loc_4d03a2
mov edx, dword ptr [eax + 8]
shl ecx, 4
add ecx, edx
mov esi, ecx
jmp short loc_4d03ab
loc_4d03a2:
mov edx, dword ptr [eax + 8]
lea ecx, [ecx + ecx*4]
lea esi, [edx + ecx*2]
loc_4d03ab:
lea eax, [esp + 01Ch]
push ebp
push eax
call near ptr _unpackAnimationFrameRotation
lea ecx, [esp + 014h]
push esi
push ecx
call near ptr _unpackAnimationFrameRotation
fld dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
add esp, 010h
fld dword ptr [esp + 018h]
fld dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fmul st(0), st(3)
fxch st(1)
fmul st(0), st(4)
faddp st(1), st(0)
fxch st(1)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_4d043d
fld dword ptr [esp + 0Ch]
lea edx, [esp + 0Ch]
fchs
push edx
fstp dword ptr [esp + 010h]
push esi
fld dword ptr [esp + 018h]
fchs
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
fchs
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fchs
fstp dword ptr [esp + 020h]
call near ptr _packAnimationFrameRotation
add esp, 8
loc_4d043d:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 030h], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 010h], edx
lea edx, [edi + 4]
push edx
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 018h], eax
push edi
lea eax, [esp + 034h]
mov dword ptr [esp + 020h], ecx
push eax
lea ecx, [esp + 018h]
push ecx
call near ptr sub_4d00e0
add esp, 010h
pop esi
pop ebp
loc_4d0496:
pop edi
add esp, 030h
ret
db 090h,090h,090h,090h,090h
.text ends
end
