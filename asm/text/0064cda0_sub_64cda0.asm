.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_64cda0:near
extern sub_649160:near
extern unk_86fc84:byte
extern unk_86fc88:byte
public sub_64cda0
public loc_64cdd6
public loc_64cdd8
public loc_64cdea
public loc_64ce3c
.text segment byte public use32 'CODE'
sub_64cda0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_64cda0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 0CBh
je short loc_64ce3c
cmp ecx, 0387h
je short loc_64cdea
cmp ecx, 0516h
jne short loc_64cdd8
loc_64cdd6:
xor eax, eax
loc_64cdd8:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_64cdea:
mov ecx, esi
call near ptr sub_649160
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je short loc_64cdd6
mov ecx, dword ptr ds:[unk_86fc88]
mov edx, dword ptr ds:[unk_86fc84]
push 0
push 0
push ecx
push edx
add esi, 0Ch
push esi
push 4
mov ecx, eax
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_64ce3c:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_64cdd6
push 041000000h
push 0
push 0
push -1
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
