.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexDie__ctor:near
extern CTaskComplexSmartFleeEntity__ctor:near
extern _Z13FindPlayerPedi:near
extern _ZN5CTasknwEj:near
extern _eh_handler_633470:near
extern unk_86db3c:byte
extern unk_86f678:byte
extern unk_c18cf0:byte
public _ZNK18CTaskComplexOnFire13CreateSubTaskEi
public loc_6334a4
public loc_6334a6
public loc_6334b8
public loc_633513
.text segment byte public use32 'CODE'
_ZNK18CTaskComplexOnFire13CreateSubTaskEi:
mov eax, dword ptr fs:[0]
mov ecx, dword ptr [esp + 4]
push -1
push offset _eh_handler_633470
push eax
xor eax, eax
cmp ecx, 0D9h
mov dword ptr fs:[0], esp
push esi
je short loc_633513
cmp ecx, 038Fh
je short loc_6334b8
cmp ecx, 0516h
jne short loc_6334a6
loc_6334a4:
xor eax, eax
loc_6334a6:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_6334b8:
push 040h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 014h], esi
test esi, esi
mov dword ptr [esp + 0Ch], 0
je short loc_6334a4
mov eax, dword ptr ds:[unk_c18cf0]
mov ecx, dword ptr ds:[unk_86f678]
mov edx, dword ptr ds:[unk_86db3c]
push eax
push ecx
push 0186A0h
push edx
push 0
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
mov ecx, esi
call near ptr CTaskComplexSmartFleeEntity__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_633513:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je near ptr loc_6334a4
push 0
push 0
push 0
push 0
push 0
push 040800000h
push 0Fh
push 0
push 0
mov ecx, eax
call near ptr CTaskComplexDie__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h
.text ends
end
