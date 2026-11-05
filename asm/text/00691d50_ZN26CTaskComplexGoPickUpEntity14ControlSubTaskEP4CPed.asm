.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN12CAnimManager16GetAnimBlockNameE12AssocGroupId:near
extern _ZN12CAnimManager17GetAnimationBlockEPKc:near
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern _ZN4CPad12JumpJustDownEv:near
extern _ZN4CPad14SprintJustDownEv:near
extern _ZN4CPad16GetPedWalkUpDownEv:near
extern _ZN4CPad19GetPedWalkLeftRightEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _twoPi:byte
extern fZero:byte
extern unk_858b88:byte
extern unk_858f34:byte
extern unk_859ab0:byte
extern unk_8d2ff8:byte
extern unk_8d2ffc:byte
extern unk_b6f178:byte
public _ZN26CTaskComplexGoPickUpEntity14ControlSubTaskEP4CPed
public loc_691d86
public loc_691da7
public loc_691db8
public loc_691df5
public loc_691e0f
public loc_691e87
public loc_691edc
public loc_691ee1
public loc_691f00
public loc_691f04
public loc_691f50
public loc_691f63
public loc_691f7c
public loc_691fa6
.text segment byte public use32 'CODE'
_ZN26CTaskComplexGoPickUpEntity14ControlSubTaskEP4CPed:
sub esp, 8
push ebx
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 02Ch]
test ecx, ecx
push edi
je short loc_691db8
mov al, byte ptr [esi + 030h]
test al, al
jne short loc_691db8
mov edx, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
lea eax, [ecx + ecx*4]
mov eax, dword ptr [edx + eax*4]
test eax, eax
jne short loc_691d86
push ecx
call near ptr _ZN12CAnimManager16GetAnimBlockNameE12AssocGroupId
push eax
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
add esp, 8
loc_691d86:
mov dl, byte ptr [eax + 010h]
mov ecx, eax
sub ecx, offset _ZN12CAnimManager14ms_aAnimBlocksE
sar ecx, 5
test dl, dl
je short loc_691da7
push ecx
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
add esp, 4
mov byte ptr [esi + 030h], 1
jmp short loc_691db8
loc_691da7:
add ecx, 063E7h
push 8
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_691db8:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je near ptr loc_691fa6
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0134h
je near ptr loc_691f7c
cmp eax, 0387h
jne near ptr loc_691fa6
mov ecx, dword ptr [esi + 028h]
mov edx, dword ptr ds:[unk_8d2ff8]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, edx
cmp eax, ecx
jbe short loc_691e0f
mov ecx, dword ptr [esi + 8]
loc_691df5:
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [ecx]
push 0
push 1
push eax
call dword ptr [edx + 018h]
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 8
ret 4
loc_691e0f:
mov ebp, dword ptr [esp + 01Ch]
mov eax, dword ptr [ebp + 0480h]
test eax, eax
je near ptr loc_691fa6
mov ebx, dword ptr [esi + 8]
mov ecx, ebp
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov edi, eax
test edi, edi
je near ptr loc_691fa6
mov ecx, edi
call near ptr _ZN4CPad16GetPedWalkUpDownEv
movsx ecx, ax
mov dword ptr [esp + 01Ch], ecx
mov ecx, edi
fild dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
call near ptr _ZN4CPad19GetPedWalkLeftRightEv
movsx edx, ax
mov dword ptr [esp + 010h], edx
mov eax, dword ptr [ebp + 014h]
test eax, eax
fild dword ptr [esp + 010h]
lea ecx, [eax + 030h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 014h]
jne short loc_691edc
lea ecx, [ebp + 4]
lea eax, [ebp + 4]
loc_691e87:
fld dword ptr [ebx + 010h]
fsub dword ptr [eax]
mov eax, dword ptr [esp + 01Ch]
push eax
push ecx
fchs
fld dword ptr [ebx + 014h]
fsub dword ptr [ecx + 4]
fpatan
fstp dword ptr [esp + 018h]
fchs
fstp dword ptr [esp]
push 0
push 0
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fsub dword ptr ds:[unk_b6f178]
add esp, 010h
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 010h]
fadd dword ptr ds:[_Pi]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_691ee1
fld dword ptr [esp + 01Ch]
fsub dword ptr ds:[_twoPi]
jmp short loc_691f00
loc_691edc:
add eax, 030h
jmp short loc_691e87
loc_691ee1:
fld dword ptr [esp + 010h]
fsub dword ptr ds:[_Pi]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_691f04
fld dword ptr [esp + 01Ch]
fadd dword ptr ds:[_twoPi]
loc_691f00:
fstp dword ptr [esp + 01Ch]
loc_691f04:
mov ecx, edi
call near ptr _ZN4CPad12JumpJustDownEv
test al, al
jne short loc_691f63
mov ecx, edi
call near ptr _ZN4CPad14SprintJustDownEv
test al, al
jne short loc_691f63
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858f34]
fnstsw ax
test ah, 041h
jne short loc_691fa6
fld dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], 1
fsub dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_859ab0]
fnstsw ax
test ah, 041h
je short loc_691f50
mov dword ptr [esp + 01Ch], 0
loc_691f50:
fild dword ptr [esp + 01Ch]
fabs
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_691fa6
loc_691f63:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push ebp
call dword ptr [edx + 018h]
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 8
ret 4
loc_691f7c:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx + 038h]
test eax, eax
jne short loc_691fa6
mov al, byte ptr [ecx + 034h]
test al, al
jne short loc_691fa6
mov eax, dword ptr [esi + 028h]
mov edi, dword ptr ds:[unk_8d2ffc]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, edi
cmp edx, eax
ja near ptr loc_691df5
loc_691fa6:
mov eax, dword ptr [esi + 8]
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
