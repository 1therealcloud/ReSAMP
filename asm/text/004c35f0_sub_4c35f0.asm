.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexFleeEntity__ctor:near
extern CTaskComplexSmartFleeEntity__ctor:near
extern _ZN15CTaskSimpleDuckC2Ehts:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4c35f0:near
extern unk_86f660:byte
extern unk_86f664:byte
extern unk_86f668:byte
extern unk_86f674:byte
extern unk_86f678:byte
extern unk_c18cf0:byte
public sub_4c35f0
public loc_4c363f
public loc_4c36b1
public loc_4c36f1
public loc_4c371d
public loc_4c371f
public loc_4c3722
.text segment byte public use32 'CODE'
sub_4c35f0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4c35f0
push eax
mov dword ptr fs:[0], esp
push ebx
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
mov eax, dword ptr [edi]
mov ebx, ecx
mov ecx, edi
call dword ptr [eax + 028h]
test eax, eax
je near ptr loc_4c3722
mov eax, dword ptr [eax + 047Ch]
mov ecx, dword ptr [eax + 040h]
test ecx, ecx
jne short loc_4c363f
mov eax, dword ptr [eax + 03Ch]
test eax, eax
je near ptr loc_4c3722
mov ecx, eax
test ecx, ecx
je near ptr loc_4c3722
loc_4c363f:
mov edx, dword ptr [ecx]
call dword ptr [edx + 028h]
mov esi, eax
test esi, esi
je near ptr loc_4c3722
movsx eax, word ptr [edi + 0Eh]
sub eax, 01ABh
je near ptr loc_4c36f1
sub eax, 01E2h
je short loc_4c36b1
sub eax, 2
jne near ptr loc_4c3722
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je near ptr loc_4c371d
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
push ecx
push 042340000h
push 1
push esi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp short loc_4c371f
loc_4c36b1:
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 1
je short loc_4c371d
mov edx, dword ptr ds:[unk_86f668]
mov ecx, dword ptr ds:[unk_86f664]
push edx
mov edx, dword ptr ds:[unk_86f660]
push ecx
push edx
push 042340000h
push 1
push esi
mov ecx, eax
call near ptr CTaskComplexFleeEntity__ctor
jmp short loc_4c371f
loc_4c36f1:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 2
je short loc_4c371d
push -1
push 0E0FFh
push 0
mov ecx, eax
call near ptr _ZN15CTaskSimpleDuckC2Ehts
jmp short loc_4c371f
loc_4c371d:
xor eax, eax
loc_4c371f:
mov dword ptr [ebx + 024h], eax
loc_4c3722:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
