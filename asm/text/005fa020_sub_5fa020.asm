.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexGangHasslePed__ctor:near
extern CTaskComplexGangHasslePed__dtor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZTV15CTaskSimpleNone:byte
extern __ftol2:near
extern _eh_handler_5fa020:near
extern _rand:near
extern sub_5f7540:near
extern unk_858628:byte
extern unk_858b14:byte
public sub_5fa020
public loc_5fa065
public loc_5fa0fc
public loc_5fa119
.text segment byte public use32 'CODE'
sub_5fa020:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5fa020
push eax
mov eax, dword ptr [esp + 014h]
mov dword ptr fs:[0], esp
sub esp, 040h
push ebx
xor ebx, ebx
cmp eax, ebx
je near ptr loc_5fa119
mov eax, dword ptr [esp + 054h]
push ebp
push esi
push edi
lea edi, [eax + 030h]
add eax, 0Ch
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], 7
mov ebp, offset _ZTV15CTaskSimpleNone
loc_5fa065:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 04Bh
jle short loc_5fa0fc
mov eax, dword ptr [esp + 010h]
mov esi, dword ptr [eax]
cmp esi, ebx
je short loc_5fa0fc
mov ecx, dword ptr [esp + 064h]
push 02EE0h
push 01F40h
push ebx
push ecx
lea ecx, [esp + 034h]
call near ptr CTaskComplexGangHasslePed__ctor
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 058h], ebx
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 01Ch], ebp
push ebx
push -1
lea edx, [edi + 0Ch]
push edx
lea eax, [esp + 030h]
push eax
push esi
mov ecx, edi
mov byte ptr [esp + 06Ch], 1
call near ptr sub_5f7540
lea ecx, [esp + 01Ch]
mov byte ptr [esp + 058h], bl
mov dword ptr [esp + 01Ch], ebp
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 024h]
mov dword ptr [esp + 058h], 0FFFFFFFFh
call near ptr CTaskComplexGangHasslePed__dtor
loc_5fa0fc:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
add ecx, 4
dec eax
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], eax
jne near ptr loc_5fa065
pop edi
pop esi
pop ebp
loc_5fa119:
mov ecx, dword ptr [esp + 044h]
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 04Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
