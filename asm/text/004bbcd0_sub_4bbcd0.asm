.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexFleePoint__ctor:near
extern CTaskComplexSmartFleePoint__ctor:near
extern CTaskComplexWalkRoundFire__ctor:near
extern CheckTaskGoToPOINT:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4bbcd0:near
extern unk_86f648:byte
extern unk_86f64c:byte
extern unk_86f66c:byte
extern unk_c18ce8:byte
public sub_4bbcd0
public loc_4bbd74
public loc_4bbd84
public loc_4bbdbf
public loc_4bbdca
public loc_4bbe05
public loc_4bbe07
public loc_4bbe0e
public loc_4bbe0f
.text segment byte public use32 'CODE'
sub_4bbcd0:
push -1
push offset _eh_handler_4bbcd0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi + 024h]
push edi
mov edi, dword ptr [esp + 028h]
test edi, edi
mov dword ptr [esp + 0Ch], ecx
lea ebx, [esi + 014h]
mov dword ptr [esp + 020h], eax
je near ptr loc_4bbe0f
push edi
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
je near ptr loc_4bbe0f
movsx eax, word ptr [esi + 0Eh]
add edi, 0Ch
cmp eax, 038Ch
push ebp
mov ebp, dword ptr [esi + 028h]
jg near ptr loc_4bbdca
je short loc_4bbd84
cmp eax, 0C8h
je short loc_4bbd74
cmp eax, 0202h
jne near ptr loc_4bbe0e
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je near ptr loc_4bbe05
mov ecx, dword ptr [esp + 024h]
push edi
push ecx
push ebx
push ebp
mov ecx, eax
call near ptr CTaskComplexWalkRoundFire__ctor
jmp near ptr loc_4bbe07
loc_4bbd74:
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax + 024h], 0
jmp near ptr loc_4bbe0e
loc_4bbd84:
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 1
je short loc_4bbdbf
mov ecx, dword ptr ds:[unk_86f64c]
mov edx, dword ptr ds:[unk_86f648]
push ecx
push edx
push 0
push ebx
mov ecx, eax
call near ptr CTaskComplexFleePoint__ctor
mov ecx, dword ptr [esp + 010h]
mov dword ptr [ecx + 024h], eax
jmp short loc_4bbe0e
loc_4bbdbf:
mov ecx, dword ptr [esp + 010h]
xor eax, eax
mov dword ptr [ecx + 024h], eax
jmp short loc_4bbe0e
loc_4bbdca:
cmp eax, 038Eh
jne short loc_4bbe0e
push 044h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 2
je short loc_4bbe05
mov edx, dword ptr ds:[unk_86f66c]
mov ecx, dword ptr ds:[unk_c18ce8]
push edx
push ecx
push 0
push ebx
mov ecx, eax
call near ptr CTaskComplexSmartFleePoint__ctor
jmp short loc_4bbe07
loc_4bbe05:
xor eax, eax
loc_4bbe07:
mov edx, dword ptr [esp + 010h]
mov dword ptr [edx + 024h], eax
loc_4bbe0e:
pop ebp
loc_4bbe0f:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
