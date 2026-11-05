.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimplePause@@QAE@H@Z:near
extern CTask_86FBB4__constructor:near
extern CTask_8700D4__constructor:near
extern CTask_HandGesture__constructor:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CTasknwEj:near
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern _ZNK19CPedGroupMembership9GetMemberEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_665e00:near
extern random:near
extern sub_5f6a50:near
extern sub_5fb210:near
extern sub_65de60:near
extern unk_858b8c:byte
extern unk_86c938:byte
extern unk_86f830:byte
extern unk_86fc2c:byte
extern unk_86fc30:byte
extern unk_86fc7c:byte
extern unk_86fc80:byte
extern unk_86fcb0:byte
public CTask_86F938__m20
public loc_665e50
public loc_665ed4
public loc_665ed6
public loc_665efa
public loc_665efc
public loc_665f11
public loc_665f38
public loc_665f77
public loc_665fd2
public loc_666008
public loc_666023
public loc_66605a
public loc_66609e
public loc_6660db
public loc_666107
public loc_666129
public loc_66613f
.text segment byte public use32 'CODE'
CTask_86F938__m20:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_665e00
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
push edi
xor edi, edi
cmp eax, edi
jne short loc_665e50
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [eax + 0478h]
and ecx, 0FFFEFFFFh
pop edi
mov dword ptr [eax + 0478h], ecx
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
loc_665e50:
mov ecx, dword ptr ds:[unk_86c938]
push ebx
push ebp
mov ebp, dword ptr [esp + 030h]
mov eax, dword ptr [ebp + 047Ch]
mov eax, dword ptr [eax + 0274h]
cmp eax, ecx
mov al, byte ptr [esi + 03Dh]
setg bl
test al, 2
je near ptr loc_665f11
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 04BAh
jne near ptr loc_665f11
mov ecx, dword ptr [esi + 0Ch]
push ebp
add ecx, 8
call near ptr sub_5fb210
push 038h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 030h], esi
cmp esi, edi
mov dword ptr [esp + 028h], edi
je short loc_665ed4
mov ecx, dword ptr ds:[unk_86fcb0]
push ecx
push 1
push 07530h
push 8
push edi
call near ptr random
add esp, 8
push eax
push 4
mov ecx, esi
call near ptr CTask_8700D4__constructor
jmp short loc_665ed6
loc_665ed4:
xor eax, eax
loc_665ed6:
mov ecx, dword ptr [ebp + 047Ch]
push edi
push 4
push eax
add ecx, 4
mov dword ptr [esp + 034h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
and dword ptr [ebp + 0478h], 0FFFEFFFFh
loc_665efa:
xor eax, eax
loc_665efc:
mov ecx, dword ptr [esp + 020h]
pop ebp
pop ebx
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
loc_665f11:
test bl, bl
jne near ptr loc_666107
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 038Bh
jne short loc_665f38
mov eax, dword ptr [esi + 010h]
cmp dword ptr [eax + 0534h], 4
jl near ptr loc_666107
loc_665f38:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0CBh
je near ptr loc_666023
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 01AAh
je near ptr loc_666023
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 02C5h
jne short loc_665f77
mov eax, dword ptr [esi]
push ebp
mov ecx, esi
call dword ptr [eax + 024h]
jmp short loc_665efc
loc_665f77:
test byte ptr [esi + 03Dh], 4
je near ptr loc_666008
push 058h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
cmp eax, edi
mov dword ptr [esp + 028h], 5
je short loc_665fd2
mov ecx, dword ptr ds:[unk_86fc30]
fld dword ptr ds:[unk_86fc2c]
mov edx, dword ptr ds:[unk_86f830]
fmul dword ptr ds:[unk_858b8c]
push edi
push edi
push ecx
push edx
push ecx
mov ecx, dword ptr [esi + 010h]
fstp dword ptr [esp]
push 03E8h
push 0C350h
push ecx
mov ecx, eax
call near ptr CTask_86FBB4__constructor
mov edi, eax
loc_665fd2:
add esi, 020h
push esi
lea ecx, [esp + 014h]
call near ptr sub_65de60
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
lea edx, [edi + 044h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
or byte ptr [edi + 054h], 8
mov dword ptr [edi + 050h], 7
mov eax, edi
jmp near ptr loc_665efc
loc_666008:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 028h], 6
jmp near ptr loc_66613f
loc_666023:
test byte ptr [esi + 03Dh], 2
je short loc_66605a
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
cmp eax, edi
mov dword ptr [esp + 028h], 2
je near ptr loc_665efa
mov ecx, dword ptr [esi + 010h]
push edi
push -1
push ecx
mov ecx, eax
call near ptr CTask_HandGesture__constructor
jmp near ptr loc_665efc
loc_66605a:
push 01Eh
push edi
call near ptr random
add esp, 8
cmp eax, 014h
jne short loc_6660db
mov ecx, dword ptr [esi + 0Ch]
add ecx, 8
call near ptr sub_5f6a50
push eax
push edi
call near ptr random
mov ecx, dword ptr [esi + 0Ch]
add esp, 8
push eax
add ecx, 8
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov edi, eax
cmp edi, ebp
jne short loc_66609e
mov ecx, dword ptr [esi + 0Ch]
add ecx, 8
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
mov edi, eax
loc_66609e:
test edi, edi
je short loc_6660db
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 3
je near ptr loc_665efa
mov edx, dword ptr ds:[unk_86fc80]
mov ecx, dword ptr ds:[unk_86fc7c]
push edx
push ecx
push edi
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
jmp near ptr loc_665efc
loc_6660db:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 4
je near ptr loc_665efa
push 032h
mov ecx, eax
call near ptr ??0CTaskSimplePause@@QAE@H@Z
jmp near ptr loc_665efc
loc_666107:
mov ecx, dword ptr [esi + 010h]
cmp ecx, edi
je short loc_666129
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_666129
push edi
push edi
push edi
push 03E99999Ah
push edi
push 05Ah
mov ecx, ebp
call near ptr _ZN4CPed3SayEtjfhhh
loc_666129:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 028h], 1
loc_66613f:
cmp eax, edi
je near ptr loc_665efa
push 041000000h
push edi
push edi
mov ecx, eax
push 01F4h
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp near ptr loc_665efc
db 090h
.text ends
end
