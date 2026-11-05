.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleRunTimedAnim__ctor_0:near
extern CTask_870314__constructor:near
extern CTask_870338__constructor:near
extern CTask_87035C__constructor:near
extern _ZN17InteriorManager_c14AreAnimsLoadedEi:near
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CTasknwEj:near
extern _eh_handler_676880:near
extern g_interiorMan:byte
extern sub_594b90:near
public CTask_8702E8__m20
public loc_6768b4
public loc_676919
public loc_676965
public loc_6769af
public loc_6769f9
public loc_676a28
public loc_676a77
public loc_676ac1
public loc_676b1f
public loc_676b98
public loc_676c20
public loc_676c22
public loc_676c79
public loc_676c9c
public loc_676cdf
public loc_676cf7
.text segment byte public use32 'CODE'
CTask_8702E8__m20:
push -1
push offset _eh_handler_676880
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_6768b4
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6768b4:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
call dword ptr [eax + 010h]
cmp eax, 0579h
jne near ptr loc_676cdf
mov ecx, dword ptr [esi + 0Ch]
mov al, byte ptr [ecx]
cmp al, 3
jne short loc_676919
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je near ptr loc_676cf7
mov ecx, dword ptr [esi + 0Ch]
xor edx, edx
mov dl, byte ptr [esi + 018h]
push edx
mov edx, dword ptr [esi + 014h]
push 0
push ecx
push edx
mov ecx, eax
call near ptr CTask_870338__constructor
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_676919:
cmp al, 4
jne short loc_676965
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 1
je near ptr loc_676cf7
mov edx, dword ptr [esi + 0Ch]
xor ecx, ecx
mov cl, byte ptr [esi + 018h]
push ecx
mov ecx, dword ptr [esi + 014h]
push 1
push edx
push ecx
mov ecx, eax
call near ptr CTask_870338__constructor
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_676965:
cmp al, 1
jne short loc_6769af
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 2
je near ptr loc_676cf7
mov ecx, dword ptr [esi + 0Ch]
xor edx, edx
mov dl, byte ptr [esi + 018h]
push edx
mov edx, dword ptr [esi + 014h]
push ecx
push edx
mov ecx, eax
call near ptr CTask_870314__constructor
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6769af:
cmp al, 2
jne short loc_6769f9
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 3
je near ptr loc_676cf7
push 041000000h
push 0
push 0
push 098967Fh
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6769f9:
cmp al, 5
jne short loc_676a77
push 0
mov ecx, offset g_interiorMan
call near ptr _ZN17InteriorManager_c14AreAnimsLoadedEi
test al, al
je near ptr loc_676cdf
mov al, byte ptr [esi + 018h]
test al, al
mov dword ptr [esp + 01Ch], 040800000h
je short loc_676a28
mov dword ptr [esp + 01Ch], 0447A0000h
loc_676a28:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 4
je near ptr loc_676cf7
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esp + 01Ch]
push 0
push ecx
push 040800000h
push edx
push 015Ah
push 054h
mov ecx, eax
call near ptr CTaskSimpleRunTimedAnim__ctor_0
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_676a77:
cmp al, 6
jne short loc_676ac1
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 5
je near ptr loc_676cf7
mov edx, dword ptr [esi + 0Ch]
xor ecx, ecx
mov cl, byte ptr [esi + 018h]
push ecx
mov ecx, dword ptr [esi + 014h]
push edx
push ecx
mov ecx, eax
call near ptr CTask_87035C__constructor
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_676ac1:
cmp al, 7
jne short loc_676b1f
push 2
mov ecx, offset g_interiorMan
call near ptr _ZN17InteriorManager_c14AreAnimsLoadedEi
test al, al
je near ptr loc_676cdf
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 6
je near ptr loc_676cf7
push 041000000h
push 0
push 0
push 01388h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_676b1f:
cmp al, 8
jne short loc_676b98
push 1
mov ecx, offset g_interiorMan
call near ptr _ZN17InteriorManager_c14AreAnimsLoadedEi
test al, al
je near ptr loc_676cdf
mov ecx, dword ptr [esp + 01Ch]
push 0
push 0
push 0
push 03F800000h
push 0
push 0BCh
call near ptr _ZN4CPed3SayEtjfhhh
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 7
je near ptr loc_676cf7
push 0
push 040800000h
push 0145h
push 056h
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_676b98:
cmp al, 9
jne near ptr loc_676c9c
push 1
mov ecx, offset g_interiorMan
call near ptr _ZN17InteriorManager_c14AreAnimsLoadedEi
test al, al
je near ptr loc_676cdf
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + 0Ch]
push 0
call near ptr sub_594b90
mov eax, dword ptr [eax + 047Ch]
mov edi, dword ptr [eax + 014h]
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
cmp eax, 057Dh
jne near ptr loc_676cdf
mov ecx, dword ptr [esp + 01Ch]
push 0
push 0
push 0
push 03F800000h
push 0
push 0BDh
mov byte ptr [edi + 0Ch], 1
call near ptr _ZN4CPed3SayEtjfhhh
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 8
je short loc_676c20
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov esi, eax
jmp short loc_676c22
loc_676c20:
xor esi, esi
loc_676c22:
or edi, 0FFFFFFFFh
push 020h
mov dword ptr [esp + 018h], edi
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 9
je short loc_676c79
push 0
push 040800000h
push 0146h
push 056h
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
push eax
mov ecx, esi
mov dword ptr [esp + 018h], edi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
pop edi
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_676c79:
xor eax, eax
push eax
mov ecx, esi
mov dword ptr [esp + 018h], edi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
pop edi
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_676c9c:
cmp al, 0Ah
jne short loc_676cdf
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 0Ah
je short loc_676cf7
push 041000000h
push 0
push 1
push 0
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_676cdf:
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx + 01Ch]
test eax, eax
je short loc_676cf7
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [edx + 0128h], 0
loc_676cf7:
mov ecx, dword ptr [esp + 0Ch]
pop edi
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h
.text ends
end
