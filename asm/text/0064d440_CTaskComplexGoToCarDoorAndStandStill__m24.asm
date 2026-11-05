.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__GetNearestCarDoor:near
extern CCarEnterExit__GetNearestCarPassengerDoor:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_6458a0:near
extern sub_645910:near
extern sub_64a5f0:near
extern sub_64e740:near
extern sub_64f1e0:near
extern sub_651210:near
public CTaskComplexGoToCarDoorAndStandStill__m24
public loc_64d46a
public loc_64d487
public loc_64d4f6
public loc_64d557
public loc_64d5aa
public loc_64d5be
public loc_64d604
public loc_64d62b
public loc_64d642
public loc_64d691
public loc_64d6ad
.text segment byte public use32 'CODE'
CTaskComplexGoToCarDoorAndStandStill__m24:
sub esp, 0Ch
push ebp
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
push edi
mov esi, ecx
call near ptr sub_6458a0
test al, al
jne short loc_64d46a
push edi
push 0CBh
call near ptr sub_64a5f0
pop edi
pop esi
pop ebp
add esp, 0Ch
ret 4
loc_64d46a:
mov al, byte ptr [esi + 048h]
test al, al
je short loc_64d487
push edi
push 0CAh
mov ecx, esi
call near ptr sub_64a5f0
pop edi
pop esi
pop ebp
add esp, 0Ch
ret 4
loc_64d487:
mov al, byte ptr [esi + 014h]
test al, al
mov eax, dword ptr [esi + 044h]
push ebx
je near ptr loc_64d557
test eax, eax
je short loc_64d4f6
push eax
mov dword ptr [esi + 034h], eax
mov eax, dword ptr [esi + 0Ch]
push eax
lea ecx, [esp + 018h]
push ecx
call near ptr sub_64e740
mov ebx, dword ptr [eax]
lea ecx, [esi + 038h]
mov edx, ecx
mov dword ptr [edx], ebx
mov ebx, dword ptr [eax + 4]
push ecx
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [edx + 4], ebx
mov eax, dword ptr [eax + 8]
push ecx
push edi
mov dword ptr [edx + 8], eax
call near ptr sub_651210
add esp, 018h
test al, al
mov ecx, esi
push edi
je near ptr loc_64d5aa
call near ptr sub_645910
push edi
push 0389h
mov ecx, esi
call near ptr sub_64a5f0
pop ebx
pop edi
pop esi
pop ebp
add esp, 0Ch
ret 4
loc_64d4f6:
mov eax, dword ptr [esi + 0Ch]
lea edx, [esi + 034h]
push edx
lea ebx, [esi + 038h]
push ebx
push eax
push edi
call near ptr CCarEnterExit__GetNearestCarDoor
add esp, 010h
test al, al
je near ptr loc_64d62b
mov eax, dword ptr [esi + 024h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 028h], ecx
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 030h], 1
mov edx, dword ptr [esi + 0Ch]
push ebx
push edx
push edi
call near ptr sub_651210
add esp, 0Ch
test al, al
mov ecx, esi
push edi
je short loc_64d5aa
call near ptr sub_645910
push edi
push 0389h
mov ecx, esi
call near ptr sub_64a5f0
pop ebx
pop edi
pop esi
pop ebp
add esp, 0Ch
ret 4
loc_64d557:
test eax, eax
jne near ptr loc_64d604
mov eax, dword ptr [esi + 0Ch]
push 1
push 1
push 1
lea ebp, [esi + 034h]
push ebp
lea ebx, [esi + 038h]
push ebx
push eax
push edi
call near ptr CCarEnterExit__GetNearestCarPassengerDoor
add esp, 01Ch
test al, al
je short loc_64d5be
mov eax, dword ptr [esi + 024h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 028h], ecx
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 030h], 1
mov edx, dword ptr [esi + 0Ch]
push ebx
push edx
push edi
call near ptr sub_651210
add esp, 0Ch
test al, al
mov ecx, esi
push edi
jne near ptr loc_64d691
loc_64d5aa:
push 0384h
call near ptr sub_64a5f0
pop ebx
pop edi
pop esi
pop ebp
add esp, 0Ch
ret 4
loc_64d5be:
mov eax, dword ptr [esi + 0Ch]
push 1
push 0
push 1
push ebp
push ebx
push eax
push edi
call near ptr CCarEnterExit__GetNearestCarPassengerDoor
add esp, 01Ch
test al, al
je short loc_64d62b
mov ecx, dword ptr [esi + 0Ch]
push ebx
push ecx
push edi
call near ptr sub_651210
add esp, 0Ch
test al, al
mov ecx, esi
push edi
jne near ptr loc_64d691
push 033Ch
call near ptr sub_64a5f0
pop ebx
pop edi
pop esi
pop ebp
add esp, 0Ch
ret 4
loc_64d604:
mov edx, dword ptr [esi + 0Ch]
push eax
push edx
call near ptr sub_64f1e0
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx + eax*4 + 0464h]
add esp, 8
test eax, eax
je short loc_64d642
test dword ptr [eax + 046Ch], 020000000h
je short loc_64d642
loc_64d62b:
push edi
push 0CBh
mov ecx, esi
call near ptr sub_64a5f0
pop ebx
pop edi
pop esi
pop ebp
add esp, 0Ch
ret 4
loc_64d642:
mov eax, dword ptr [esi + 044h]
push eax
mov dword ptr [esi + 034h], eax
push ecx
lea eax, [esp + 018h]
push eax
call near ptr sub_64e740
mov ebx, dword ptr [eax]
lea ecx, [esi + 038h]
mov edx, ecx
mov dword ptr [edx], ebx
mov ebx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ebx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esi + 024h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 028h], edx
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 030h], 1
mov eax, dword ptr [esi + 0Ch]
push ecx
push eax
push edi
call near ptr sub_651210
add esp, 018h
test al, al
push edi
je short loc_64d6ad
mov ecx, esi
loc_64d691:
call near ptr sub_645910
push edi
push 0389h
mov ecx, esi
call near ptr sub_64a5f0
pop ebx
pop edi
pop esi
pop ebp
add esp, 0Ch
ret 4
loc_64d6ad:
push 0384h
mov ecx, esi
call near ptr sub_64a5f0
pop ebx
pop edi
pop esi
pop ebp
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
