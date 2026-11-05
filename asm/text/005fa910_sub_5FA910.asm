.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_8706CC__constructor:near
extern CTask_8706CC__destructor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_5fa910:near
extern sub_5f7540:near
public _sub_5FA910
public loc_5fa954
public loc_5fa967
public loc_5fa973
public loc_5fa976
public loc_5fa9af
public loc_5fa9b1
public loc_5faa2f
public loc_5faa32
.text segment byte public use32 'CODE'
_sub_5FA910:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5fa910
push eax
mov dword ptr fs:[0], esp
sub esp, 028h
push edi
mov edi, dword ptr [esp + 040h]
test edi, edi
je near ptr loc_5faa32
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 048h]
lea ebx, [esi + 030h]
xor ebp, ebp
mov dword ptr [esp + 04Ch], 0497423F0h
add esi, 0Ch
mov dword ptr [esp + 010h], 7
loc_5fa954:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5fa9b1
mov eax, dword ptr [ecx + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_5fa967
lea edx, [ecx + 4]
loc_5fa967:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_5fa973
add eax, 030h
jmp short loc_5fa976
loc_5fa973:
lea eax, [edi + 4]
loc_5fa976:
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax]
fsub dword ptr [edx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr [esp + 04Ch]
fnstsw ax
test ah, 5
jp short loc_5fa9af
fstp dword ptr [esp + 04Ch]
mov ebp, ecx
jmp short loc_5fa9b1
loc_5fa9af:
fstp st(0)
loc_5fa9b1:
mov eax, dword ptr [esp + 010h]
add esi, 4
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_5fa954
test ebp, ebp
je short loc_5faa2f
push 041200000h
push edi
lea ecx, [esp + 020h]
call near ptr CTask_8706CC__constructor
lea ecx, [esp + 010h]
mov dword ptr [esp + 040h], 0
call near ptr _ZN11CTaskSimpleC2Ev
mov esi, offset _ZTV15CTaskSimpleNone
mov dword ptr [esp + 010h], esi
push 0
push -1
lea eax, [ebx + 0Ch]
push eax
lea ecx, [esp + 024h]
push ecx
push ebp
mov ecx, ebx
mov byte ptr [esp + 054h], 1
call near ptr sub_5f7540
lea ecx, [esp + 010h]
mov byte ptr [esp + 040h], 0
mov dword ptr [esp + 010h], esi
call near ptr _ZN11CTaskSimpleD2Ev
mov edx, dword ptr [esp + 048h]
lea ecx, [esp + 018h]
mov dword ptr [edx], edi
mov dword ptr [esp + 040h], 0FFFFFFFFh
call near ptr CTask_8706CC__destructor
loc_5faa2f:
pop esi
pop ebp
pop ebx
loc_5faa32:
mov ecx, dword ptr [esp + 02Ch]
xor eax, eax
pop edi
mov dword ptr fs:[0], ecx
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
