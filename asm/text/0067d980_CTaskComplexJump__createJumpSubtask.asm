.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleClimb__ctor:near
extern CTaskSimpleHitHead__ctor:near
extern CTaskSimpleJumpLaunch__ctor:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN24CTaskComplexInAirAndLandC2Ebb:near
extern _ZN5CTasknwEj:near
extern _ZTV24CTaskComplexInAirAndLand:byte
extern _eh_handler_67d980:near
extern sub_5f7f10:near
extern unk_8d2f34:byte
public CTaskComplexJump__createJumpSubtask
public loc_67d9ea
public loc_67d9ec
public loc_67da25
public loc_67da56
public loc_67da58
public loc_67da7c
public loc_67da84
public loc_67dabb
public loc_67dabe
public loc_67dad6
public loc_67db23
public loc_67db5a
public loc_67db76
public loc_67db7a
public loc_67db9d
public loc_67db9f
public loc_67dba1
.text segment byte public use32 'CODE'
CTaskComplexJump__createJumpSubtask:
push -1
push offset _eh_handler_67d980
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr [esp + 014h]
push ebx
push esi
xor esi, esi
cmp eax, 0FEh
push edi
mov edi, ecx
jg near ptr loc_67db5a
je near ptr loc_67da84
sub eax, 0D2h
je short loc_67da25
sub eax, 01Eh
jne near ptr loc_67dba1
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov ebx, 1
mov dword ptr [esp + 018h], ebx
je short loc_67d9ea
push esi
push ebx
mov ecx, eax
call near ptr _ZN24CTaskComplexInAirAndLandC2Ebb
mov esi, eax
jmp short loc_67d9ec
loc_67d9ea:
xor esi, esi
loc_67d9ec:
mov ecx, dword ptr [edi + 8]
test ecx, ecx
mov dword ptr [esp + 018h], 0FFFFFFFFh
je near ptr loc_67dba1
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0FEh
jne near ptr loc_67dba1
mov ecx, dword ptr [edi + 8]
mov al, byte ptr [ecx + 0Ch]
test al, al
je near ptr loc_67dba1
mov byte ptr [esi + 0Eh], bl
jmp near ptr loc_67dba1
loc_67da25:
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 0
mov ebx, 1
je short loc_67da56
cmp dword ptr [edi + 0Ch], ebx
sete dl
mov ecx, eax
push edx
call near ptr CTaskSimpleJumpLaunch__ctor
mov esi, eax
jmp short loc_67da58
loc_67da56:
xor esi, esi
loc_67da58:
mov al, byte ptr [edi + 010h]
test al, al
mov dword ptr [esp + 018h], 0FFFFFFFFh
jne short loc_67da7c
mov eax, dword ptr [esp + 024h]
push eax
call near ptr sub_5f7f10
add esp, 4
test al, al
je near ptr loc_67dba1
loc_67da7c:
mov byte ptr [esi + 025h], bl
jmp near ptr loc_67dba1
loc_67da84:
mov ecx, dword ptr [edi + 8]
test ecx, ecx
je near ptr loc_67db23
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0D2h
jne near ptr loc_67db23
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
mov esi, dword ptr [edi + 8]
mov ebx, 1
mov byte ptr [esp + 020h], bl
je short loc_67dabb
add eax, 030h
jmp short loc_67dabe
loc_67dabb:
lea eax, [ecx + 4]
loc_67dabe:
fld dword ptr [esi + 010h]
fsub dword ptr [eax + 8]
fcomp dword ptr ds:[unk_8d2f34]
fnstsw ax
test ah, 5
jp short loc_67dad6
mov byte ptr [esp + 020h], 2
loc_67dad6:
cmp dword ptr [edi + 0Ch], ebx
sete al
push 030h
mov byte ptr [esp + 028h], al
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 0Ch], eax
test eax, eax
mov dword ptr [esp + 018h], 3
je near ptr loc_67db9d
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esi + 01Ch]
push edx
mov edx, dword ptr [esp + 024h]
push edx
xor edx, edx
mov dl, byte ptr [esi + 018h]
add esi, 8
push edx
mov edx, dword ptr [esi + 0Ch]
push edx
push esi
push ecx
mov ecx, eax
call near ptr CTaskSimpleClimb__ctor
jmp short loc_67db9f
loc_67db23:
push 010h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 024h], esi
test esi, esi
mov dword ptr [esp + 018h], 4
je short loc_67db76
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset _ZTV24CTaskComplexInAirAndLand
mov byte ptr [esi + 0Ch], 1
mov byte ptr [esi + 0Dh], 0
mov byte ptr [esi + 0Eh], 0
jmp short loc_67dba1
loc_67db5a:
cmp eax, 01F4h
je short loc_67db7a
cmp eax, 0516h
jne short loc_67dba1
mov eax, dword ptr [esp + 024h]
and dword ptr [eax + 046Ch], 0FFFFFDFFh
loc_67db76:
xor esi, esi
jmp short loc_67dba1
loc_67db7a:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 018h], 2
je short loc_67db9d
mov ecx, eax
call near ptr CTaskSimpleHitHead__ctor
jmp short loc_67db9f
loc_67db9d:
xor eax, eax
loc_67db9f:
mov esi, eax
loc_67dba1:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
