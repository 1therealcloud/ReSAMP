.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_HandGesture__constructor:near
extern _CTask_86FA8C__destructor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_5fa820:near
extern sub_5f7540:near
public sub_5fa820
public loc_5fa866
public loc_5fa8da
public loc_5fa8f4
.text segment byte public use32 'CODE'
sub_5fa820:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
push -1
push offset _eh_handler_5fa820
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 030h
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
push ebx
push esi
push edi
je near ptr loc_5fa8f4
mov eax, dword ptr [ebp + 8]
lea edi, [eax + 030h]
add eax, 0Ch
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], 8
mov ebx, offset _ZTV15CTaskSimpleNone
loc_5fa866:
mov esi, dword ptr [eax]
test esi, esi
je short loc_5fa8da
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_5fa8da
mov eax, dword ptr [ebp + 0Ch]
push 0
push -1
push eax
lea ecx, [esp + 02Ch]
call near ptr CTask_HandGesture__constructor
lea ecx, [esp + 018h]
mov dword ptr [esp + 044h], 0
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 018h], ebx
push 0
push -1
lea ecx, [edi + 0Ch]
push ecx
lea edx, [esp + 02Ch]
push edx
push esi
mov ecx, edi
mov byte ptr [esp + 058h], 1
call near ptr sub_5f7540
lea ecx, [esp + 018h]
mov byte ptr [esp + 044h], 0
mov dword ptr [esp + 018h], ebx
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 020h]
mov dword ptr [esp + 044h], 0FFFFFFFFh
call near ptr _CTask_86FA8C__destructor
loc_5fa8da:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
add eax, 4
dec ecx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ecx
jne near ptr loc_5fa866
loc_5fa8f4:
mov ecx, dword ptr [esp + 03Ch]
pop edi
pop esi
xor eax, eax
mov dword ptr fs:[0], ecx
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
