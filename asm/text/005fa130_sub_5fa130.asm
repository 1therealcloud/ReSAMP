.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleeEntity__ctor:near
extern CTaskComplexSmartFleeEntity__dtor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_5fa130:near
extern _rand:near
extern sub_5f7540:near
extern unk_859a44:byte
extern unk_86f678:byte
extern unk_c18cf0:byte
public sub_5fa130
public loc_5fa179
public loc_5fa17c
public loc_5fa188
public loc_5fa18b
public loc_5fa1d6
public loc_5fa260
public loc_5fa27a
.text segment byte public use32 'CODE'
sub_5fa130:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
push -1
push offset _eh_handler_5fa130
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 058h
push ebx
push esi
mov esi, dword ptr [ebp + 0Ch]
test esi, esi
push edi
je near ptr loc_5fa27a
mov edx, dword ptr [ebp + 8]
mov eax, dword ptr [edx + 028h]
test eax, eax
lea edi, [edx + 030h]
je near ptr loc_5fa27a
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_5fa179
lea eax, [ecx + 030h]
jmp short loc_5fa17c
loc_5fa179:
add eax, 4
loc_5fa17c:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_5fa188
add ecx, 030h
jmp short loc_5fa18b
loc_5fa188:
lea ecx, [esi + 4]
loc_5fa18b:
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ecx]
fsub dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859a44]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je near ptr loc_5fa27a
add edx, 0Ch
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], 8
mov ebx, offset _ZTV15CTaskSimpleNone
loc_5fa1d6:
mov esi, dword ptr [edx]
test esi, esi
je near ptr loc_5fa260
call near ptr _rand
mov eax, dword ptr ds:[unk_c18cf0]
mov ecx, dword ptr ds:[unk_86f678]
mov edx, dword ptr [ebp + 0Ch]
push eax
push ecx
push 02710h
push 042700000h
push 0
push edx
lea ecx, [esp + 038h]
call near ptr CTaskComplexSmartFleeEntity__ctor
lea ecx, [esp + 018h]
mov dword ptr [esp + 06Ch], 0
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 018h], ebx
push 0
push -1
lea eax, [edi + 0Ch]
push eax
lea ecx, [esp + 02Ch]
push ecx
push esi
mov ecx, edi
mov byte ptr [esp + 080h], 1
call near ptr sub_5f7540
lea ecx, [esp + 018h]
mov byte ptr [esp + 06Ch], 0
mov dword ptr [esp + 018h], ebx
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 020h]
mov dword ptr [esp + 06Ch], 0FFFFFFFFh
call near ptr CTaskComplexSmartFleeEntity__dtor
loc_5fa260:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
add edx, 4
dec eax
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
jne near ptr loc_5fa1d6
loc_5fa27a:
mov ecx, dword ptr [esp + 064h]
pop edi
pop esi
xor eax, eax
mov dword ptr fs:[0], ecx
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h
.text ends
end
