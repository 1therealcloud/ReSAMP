.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleePoint__ctor:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern _eh_handler_65c530:near
extern _rand:near
extern unk_858b14:byte
extern unk_858b40:byte
public sub_65c530
public loc_65c56b
public loc_65c56d
public loc_65c57f
public loc_65c5a1
public loc_65c5a4
public loc_65c5fd
public loc_65c612
.text segment byte public use32 'CODE'
sub_65c530:
push -1
push offset _eh_handler_65c530
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 018h]
xor eax, eax
cmp ecx, 0CBh
je near ptr loc_65c612
cmp ecx, 038Eh
je short loc_65c57f
cmp ecx, 0516h
jne short loc_65c56d
loc_65c56b:
xor eax, eax
loc_65c56d:
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_65c57f:
mov eax, dword ptr [esi + 028h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 034h], ecx
mov dword ptr [esi + 038h], eax
mov byte ptr [esi + 03Ch], 1
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_65c5a1
lea eax, [ecx + 030h]
jmp short loc_65c5a4
loc_65c5a1:
add eax, 4
loc_65c5a4:
mov ecx, dword ptr [eax]
push edi
lea edi, [esi + 010h]
mov edx, edi
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
push 044h
mov dword ptr [edx + 8], eax
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 1
je short loc_65c5fd
mov ecx, dword ptr [esi + 01Ch]
mov edx, dword ptr [esi + 020h]
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + 024h]
push edx
push ecx
push edi
mov ecx, eax
call near ptr CTaskComplexSmartFleePoint__ctor
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_65c5fd:
pop edi
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_65c612:
push 020h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 4], esi
test esi, esi
mov dword ptr [esp + 010h], 0
je near ptr loc_65c56b
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
push 041000000h
push 0
fmul dword ptr ds:[unk_858b14]
push 0
fmul dword ptr ds:[unk_858b40]
call near ptr __ftol2
push eax
mov ecx, esi
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
