.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN4CPad12JumpJustDownEv:near
extern _ZN4CPad16GetPedWalkUpDownEv:near
extern _ZN4CPad19GetPedWalkLeftRightEv:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern fZero:byte
extern sub_67ba80:near
extern unk_b6f178:byte
public CTaskComplexStuckInAir__m28
public loc_67bee3
public loc_67befa
public loc_67bf64
public loc_67bf99
public loc_67bfb3
public loc_67bfd0
public loc_67c00a
public loc_67c016
public loc_67c07a
public loc_67c091
public loc_67c0a0
public loc_67c0b1
.text segment byte public use32 'CODE'
CTaskComplexStuckInAir__m28:
push ecx
push ebp
push esi
push edi
mov edi, ecx
mov ebp, dword ptr [edi + 8]
mov eax, dword ptr [ebp]
mov ecx, ebp
call dword ptr [eax + 010h]
cmp eax, 0D3h
mov esi, dword ptr [esp + 014h]
jg near ptr loc_67c07a
je near ptr loc_67c016
sub eax, 0CBh
je short loc_67bee3
sub eax, 5
jne near ptr loc_67c0a0
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 8]
test eax, eax
je near ptr loc_67c0a0
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0CFh
jne near ptr loc_67c0a0
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
mov cl, byte ptr [eax + 8]
test cl, cl
je near ptr loc_67c0a0
mov ecx, dword ptr [esi + 047Ch]
cmp word ptr [ecx + 0272h], 0
je near ptr loc_67c0a0
or dword ptr [esi + 046Ch], 1
jmp near ptr loc_67c0a0
loc_67bee3:
mov edx, dword ptr [esi + 047Ch]
cmp word ptr [edx + 0272h], 0
jne short loc_67befa
xor ebp, ebp
jmp near ptr loc_67c0a0
loc_67befa:
mov eax, dword ptr [esi + 0480h]
test eax, eax
push ebx
je near ptr loc_67bfb3
mov ecx, esi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ebx, eax
mov ecx, ebx
call near ptr _ZN4CPad19GetPedWalkLeftRightEv
movsx eax, ax
mov dword ptr [esp + 018h], eax
mov ecx, ebx
fild dword ptr [esp + 018h]
fstp dword ptr [esp + 010h]
call near ptr _ZN4CPad16GetPedWalkUpDownEv
movsx ecx, ax
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fabs
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_67bf64
fld dword ptr [esp + 018h]
fabs
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_67bf99
loc_67bf64:
mov edx, dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
push edx
fchs
push ecx
fstp dword ptr [esp]
push 0
push 0
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fsub dword ptr ds:[unk_b6f178]
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
push eax
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fstp dword ptr [esi + 055Ch]
add esp, 014h
loc_67bf99:
mov ecx, ebx
call near ptr _ZN4CPad12JumpJustDownEv
test al, al
je short loc_67bfb3
push esi
push 0D3h
mov ecx, edi
call near ptr sub_67ba80
mov ebp, eax
loc_67bfb3:
mov ecx, dword ptr [esi + 046Ch]
and ecx, 0FFFFFDFFh
or ecx, 1
mov dword ptr [esi + 046Ch], ecx
mov ebx, 074h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_67bfd0:
mov eax, dword ptr [esi + 018h]
push ebx
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
add esp, 8
test ecx, ecx
je short loc_67c00a
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_67c00a
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_67c00a
mov dword ptr [ecx + 01Ch], 0C1000000h
loc_67c00a:
inc ebx
cmp ebx, 079h
jle short loc_67bfd0
pop ebx
jmp near ptr loc_67c0a0
loc_67c016:
mov edx, dword ptr [esi + 047Ch]
cmp word ptr [edx + 0272h], 0
je short loc_67c0a0
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
je short loc_67c0a0
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 8]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0F1h
je short loc_67c091
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 8]
test eax, eax
je short loc_67c0a0
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 8]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0F1h
jne short loc_67c0a0
jmp short loc_67c091
loc_67c07a:
cmp eax, 038Ch
jne short loc_67c0a0
mov eax, dword ptr [esi + 047Ch]
cmp word ptr [eax + 0272h], 0
je short loc_67c0a0
loc_67c091:
push esi
mov ecx, edi
push 0CBh
call near ptr sub_67ba80
mov ebp, eax
loc_67c0a0:
mov ecx, dword ptr [edi + 8]
cmp ebp, ecx
je short loc_67c0b1
mov edx, dword ptr [ecx]
push 0
push 1
push esi
call dword ptr [edx + 018h]
loc_67c0b1:
pop edi
pop esi
mov eax, ebp
pop ebp
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
