.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__GetNearestCarDoor:near
extern CCarEnterExit__GetNearestCarPassengerDoor:near
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _ZNK4CPed8IsPlayerEv:near
extern sub_645700:near
extern sub_6458a0:near
extern sub_64a5f0:near
extern sub_64e740:near
extern sub_651210:near
extern unk_86ec40:byte
public CTaskComplexGoToCarDoorAndStandStill__m28
public loc_64a838
public loc_64a883
public loc_64a8b1
public loc_64a8dd
public loc_64a8eb
public loc_64a95b
public loc_64a9a1
public loc_64a9f5
public loc_64aa04
public loc_64aa5c
public loc_64aa8f
public loc_64aaa1
public loc_64aadb
public loc_64ab0d
public loc_64ab5d
public loc_64ab84
public loc_64abca
public loc_64abd4
public loc_64abd5
.text segment byte public use32 'CODE'
CTaskComplexGoToCarDoorAndStandStill__m28:
sub esp, 048h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
push edi
xor edi, edi
test eax, eax
jne short loc_64a838
pop edi
pop esi
add esp, 048h
ret 4
loc_64a838:
push ebx
mov ebx, dword ptr [esp + 058h]
cmp dword ptr [ebx + 0598h], 6
je short loc_64a883
mov eax, dword ptr [eax + 0460h]
test eax, eax
je short loc_64a883
mov ecx, eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_64a883
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0460h]
cmp dword ptr [ecx + 0530h], 03Fh
jne short loc_64a883
push ebx
push 0CBh
mov ecx, esi
call near ptr sub_64a5f0
pop ebx
pop edi
pop esi
add esp, 048h
ret 4
loc_64a883:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 033Ch
jg short loc_64a8eb
je short loc_64a8b1
cmp eax, 0CAh
jl near ptr loc_64abd5
cmp eax, 0CBh
jle short loc_64a8b1
cmp eax, 032Ah
jne near ptr loc_64abd5
loc_64a8b1:
mov eax, dword ptr [esi + 034h]
test eax, eax
je short loc_64a8dd
push eax
mov eax, dword ptr [esi + 0Ch]
push eax
lea ecx, [esp + 02Ch]
push ecx
call near ptr sub_64e740
mov ecx, dword ptr [eax]
lea edx, [esi + 038h]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [edx + 8], eax
loc_64a8dd:
mov edi, dword ptr [esi + 8]
pop ebx
mov eax, edi
pop edi
pop esi
add esp, 048h
ret 4
loc_64a8eb:
sub eax, 0384h
push ebp
je near ptr loc_64aa04
sub eax, 5
jne near ptr loc_64abd4
mov ecx, dword ptr [esi + 034h]
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
lea eax, [esp + 03Ch]
push eax
call near ptr sub_64e740
mov edi, dword ptr [eax]
mov dword ptr [esp + 01Ch], edi
mov ebp, dword ptr [eax + 4]
mov dword ptr [esp + 020h], ebp
mov ecx, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [esp + 018h], ecx
push ebx
mov ecx, esi
call near ptr sub_6458a0
test al, al
jne short loc_64a95b
mov eax, dword ptr [esp + 018h]
lea edx, [esi + 038h]
mov dword ptr [edx], edi
push ebx
mov dword ptr [edx + 4], ebp
push 0CBh
mov dword ptr [edx + 8], eax
call near ptr sub_64a5f0
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
add esp, 048h
ret 4
loc_64a95b:
mov edx, dword ptr [esi + 0Ch]
lea ecx, [esp + 010h]
push ecx
push edx
push ebx
call near ptr sub_651210
add esp, 0Ch
test al, al
jne short loc_64a9a1
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
lea eax, [esi + 038h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + 4], edx
push ebx
mov dword ptr [eax + 8], ecx
push 0384h
mov ecx, esi
call near ptr sub_64a5f0
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
add esp, 048h
ret 4
loc_64a9a1:
lea edx, [esp + 010h]
push edx
lea edi, [esi + 038h]
lea eax, [esp + 020h]
push edi
push eax
call near ptr CVector__Sub
add esp, 0Ch
lea ecx, [esp + 01Ch]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_86ec40]
fnstsw ax
test ah, 041h
jne short loc_64a9f5
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
mov dword ptr [edi], ecx
mov dword ptr [edi + 4], edx
mov edx, dword ptr [esi]
push ebx
mov ecx, esi
mov dword ptr [edi + 8], eax
call dword ptr [edx + 024h]
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
add esp, 048h
ret 4
loc_64a9f5:
mov edi, dword ptr [esi + 8]
pop ebp
pop ebx
mov eax, edi
pop edi
pop esi
add esp, 048h
ret 4
loc_64aa04:
mov eax, dword ptr [esi + 034h]
mov ecx, dword ptr [esi + 0Ch]
push eax
push ecx
lea edx, [esp + 048h]
push edx
call near ptr sub_64e740
mov edi, dword ptr [eax]
mov dword ptr [esp + 01Ch], edi
mov ebp, dword ptr [eax + 4]
add esp, 0Ch
mov dword ptr [esp + 014h], ebp
mov eax, dword ptr [eax + 8]
push ebx
mov ecx, esi
mov dword ptr [esp + 01Ch], eax
call near ptr sub_6458a0
test al, al
jne short loc_64aa5c
mov edx, dword ptr [esp + 018h]
lea ecx, [esi + 038h]
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], ebp
push ebx
mov dword ptr [ecx + 8], edx
push 0CBh
mov ecx, esi
call near ptr sub_64a5f0
mov edi, eax
jmp near ptr loc_64abca
loc_64aa5c:
mov eax, dword ptr [esi + 044h]
test eax, eax
mov edx, dword ptr [esi + 0Ch]
jne near ptr loc_64ab84
mov al, byte ptr [esi + 014h]
test al, al
mov dword ptr [esp + 05Ch], 0
lea ecx, [esp + 010h]
lea eax, [esp + 05Ch]
je short loc_64aa8f
push eax
push ecx
push edx
push ebx
call near ptr CCarEnterExit__GetNearestCarDoor
add esp, 010h
jmp short loc_64aaa1
loc_64aa8f:
push 1
push 1
push 1
push eax
push ecx
push edx
push ebx
call near ptr CCarEnterExit__GetNearestCarPassengerDoor
add esp, 01Ch
loc_64aaa1:
test al, al
je short loc_64aadb
mov edx, dword ptr [esp + 010h]
mov edi, dword ptr [esi + 8]
lea eax, [esi + 038h]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 05Ch]
mov edx, dword ptr [esi + 018h]
push 0
push edx
mov dword ptr [esi + 034h], ecx
push eax
mov ecx, edi
call near ptr sub_645700
jmp near ptr loc_64abca
loc_64aadb:
mov al, byte ptr [esi + 014h]
test al, al
je short loc_64ab0d
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
lea eax, [esi + 038h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + 4], edx
push ebx
mov dword ptr [eax + 8], ecx
push 0CBh
mov ecx, esi
call near ptr sub_64a5f0
mov edi, eax
jmp near ptr loc_64abca
loc_64ab0d:
mov ecx, dword ptr [esi + 0Ch]
push 1
push 0
push 1
lea edx, [esp + 068h]
push edx
lea eax, [esp + 020h]
push eax
push ecx
push ebx
call near ptr CCarEnterExit__GetNearestCarPassengerDoor
add esp, 01Ch
test al, al
push ebx
je short loc_64ab5d
mov edx, dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 014h]
lea eax, [esi + 038h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 034h], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
push 033Ch
mov ecx, esi
call near ptr sub_64a5f0
mov edi, eax
jmp short loc_64abca
loc_64ab5d:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
lea edx, [esi + 038h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [edx + 4], ecx
push 0CBh
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr sub_64a5f0
mov edi, eax
jmp short loc_64abca
loc_64ab84:
mov ecx, dword ptr [esi + 034h]
push ecx
push edx
lea eax, [esp + 054h]
push eax
call near ptr sub_64e740
mov edx, dword ptr [eax]
mov dword ptr [esp + 01Ch], edx
mov edi, dword ptr [eax + 4]
lea ecx, [esi + 038h]
add esp, 0Ch
mov ebp, ecx
mov dword ptr [esp + 014h], edi
mov eax, dword ptr [eax + 8]
mov dword ptr [ebp], edx
mov edx, dword ptr [esi + 018h]
push 0
push edx
mov dword ptr [ebp + 4], edi
push ecx
mov ecx, dword ptr [esi + 8]
mov dword ptr [esp + 024h], eax
mov dword ptr [ebp + 8], eax
call near ptr sub_645700
mov edi, dword ptr [esi + 8]
loc_64abca:
or dword ptr [ebx + 0474h], 080000000h
loc_64abd4:
pop ebp
loc_64abd5:
pop ebx
mov eax, edi
pop edi
pop esi
add esp, 048h
ret 4
.text ends
end
