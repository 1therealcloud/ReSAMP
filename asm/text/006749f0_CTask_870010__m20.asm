.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleScratchHead@@QAE@XZ:near
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern CTask_87004C__constructor:near
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6749f0:near
extern unk_86fc84:byte
extern unk_86fc88:byte
extern unk_870188:byte
extern unk_87018c:byte
public CTask_870010__m20
public loc_674a28
public loc_674a3c
public loc_674a8a
public loc_674ae9
public loc_674aeb
public loc_674b15
public loc_674b64
.text segment byte public use32 'CODE'
CTask_870010__m20:
push -1
push offset _eh_handler_6749f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0387h
jg short loc_674a8a
je near ptr loc_674b64
sub eax, 0190h
je short loc_674a3c
sub eax, 015h
loc_674a28:
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_674a3c:
mov ecx, dword ptr [esp + 018h]
push 0
push 0
push 0
push 03F800000h
push 0
push 0CEh
call near ptr _ZN4CPed3SayEtjfhhh
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_674a28
mov ecx, eax
call near ptr ??0CTaskSimpleScratchHead@@QAE@XZ
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_674a8a:
sub eax, 038Bh
je near ptr loc_674b64
sub eax, 0Dh
jne short loc_674a28
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_674b15
push 058h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 2
je short loc_674ae9
mov ecx, dword ptr ds:[unk_87018c]
mov edx, dword ptr ds:[unk_870188]
push 1
push 1
push ecx
mov ecx, dword ptr [esi + 018h]
push edx
push 03F000000h
push 03E8h
push 0C350h
push ecx
mov ecx, eax
call near ptr CTask_87004C__constructor
jmp short loc_674aeb
loc_674ae9:
xor eax, eax
loc_674aeb:
add esi, 0Ch
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 4]
mov esi, dword ptr [esi + 8]
push edi
lea edi, [eax + 044h]
mov dword ptr [edi], ecx
mov dword ptr [edi + 4], edx
mov dword ptr [edi + 8], esi
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_674b15:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 3
je near ptr loc_674a28
mov edx, dword ptr ds:[unk_86fc88]
mov ecx, dword ptr ds:[unk_86fc84]
push 0
push 0
push edx
push ecx
add esi, 0Ch
push esi
push 4
mov ecx, eax
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_674b64:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je near ptr loc_674a28
mov edx, dword ptr [esp + 018h]
mov ecx, dword ptr [edx + 04D4h]
push 0
push 040800000h
push 4
push ecx
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h
.text ends
end
