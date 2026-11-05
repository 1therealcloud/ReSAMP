.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_8700D4__constructor:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK19CPedGroupMembership9GetMemberEi:near
extern __ftol2:near
extern _eh_handler_65dff0:near
extern _rand:near
extern sub_5f6a50:near
extern unk_858628:byte
extern unk_858b14:byte
extern unk_859000:byte
extern unk_86f934:byte
extern unk_86fc7c:byte
extern unk_86fc80:byte
public CTask_86F8FC__m20
public loc_65e044
public loc_65e0c3
public loc_65e137
public loc_65e1d8
.text segment byte public use32 'CODE'
CTask_86F8FC__m20:
push -1
push offset _eh_handler_65dff0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 8
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0Ch]
push edi
add ecx, 8
call near ptr sub_5f6a50
mov ecx, dword ptr [esi + 8]
test ecx, ecx
mov ebx, eax
mov dword ptr [esp + 010h], ebx
je near ptr loc_65e0c3
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0CBh
je short loc_65e044
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 01AAh
jne short loc_65e0c3
loc_65e044:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fild dword ptr [esp + 010h]
fmul st(0), st(1)
call near ptr __ftol2
fstp st(0)
mov ecx, dword ptr [esi + 0Ch]
push eax
add ecx, 8
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov edi, eax
test edi, edi
je short loc_65e0c3
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je near ptr loc_65e1d8
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
push edx
push edi
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
pop edi
pop esi
pop ebx
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
add esp, 014h
ret 4
loc_65e0c3:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp ebx, 3
jl short loc_65e137
cmp eax, 05Fh
jg short loc_65e137
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 2
je near ptr loc_65e1d8
push 041000000h
push 0
push 0
push 01388h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
pop edi
pop esi
pop ebx
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
add esp, 014h
ret 4
loc_65e137:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_86f934]
call near ptr __ftol2
mov ecx, 03A98h
sub ecx, eax
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ebx, 1
push 038h
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], ecx
mov byte ptr [esi + 018h], bl
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 0Ch], esi
test esi, esi
mov dword ptr [esp + 01Ch], ebx
je short loc_65e1d8
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
push 03D4CCCCDh
push ebx
fmul dword ptr ds:[unk_858b14]
push 01388h
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
mov ecx, esi
push eax
push 4
call near ptr CTask_8700D4__constructor
pop edi
pop esi
pop ebx
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
add esp, 014h
ret 4
loc_65e1d8:
mov ecx, dword ptr [esp + 014h]
pop edi
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 014h
ret 4
db 090h,090h
.text ends
end
