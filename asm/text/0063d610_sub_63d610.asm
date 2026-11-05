.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN28CTaskUtilityLineUpPedWithCarC2ERK7CVectoriii:near
extern _Znwj:near
extern _eh_handler_63d610:near
extern sub_64e740:near
public sub_63d610
public loc_63d643
public loc_63d654
public loc_63d665
public loc_63d66c
public loc_63d67a
public loc_63d6d9
public loc_63d6db
.text segment byte public use32 'CODE'
sub_63d610:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_63d610
push eax
mov dword ptr fs:[0], esp
sub esp, 018h
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [esp + 02Ch]
cmp dword ptr [eax + 0460h], ecx
jne short loc_63d643
mov dword ptr [edi + 010h], 0Ah
jmp short loc_63d66c
loc_63d643:
cmp dword ptr [eax + 0464h], ecx
jne short loc_63d654
mov dword ptr [edi + 010h], 8
jmp short loc_63d66c
loc_63d654:
cmp dword ptr [eax + 0468h], ecx
jne short loc_63d665
mov dword ptr [edi + 010h], 0Bh
jmp short loc_63d66c
loc_63d665:
mov dword ptr [edi + 010h], 9
loc_63d66c:
mov edx, dword ptr [ecx + 014h]
test edx, edx
push esi
lea esi, [edx + 030h]
jne short loc_63d67a
lea esi, [ecx + 4]
loc_63d67a:
mov ecx, dword ptr [edi + 010h]
push ecx
push eax
lea edx, [esp + 01Ch]
push edx
call near ptr sub_64e740
fld dword ptr [eax]
fsub dword ptr [esi]
push 01Ch
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fstp dword ptr [esp + 020h]
call near ptr _Znwj
add esp, 010h
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 0
pop esi
je short loc_63d6d9
mov ecx, dword ptr [edi + 010h]
push ecx
push 0
push 0258h
lea edx, [esp + 010h]
push edx
mov ecx, eax
call near ptr _ZN28CTaskUtilityLineUpPedWithCarC2ERK7CVectoriii
jmp short loc_63d6db
loc_63d6d9:
xor eax, eax
loc_63d6db:
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [edi + 024h], eax
pop edi
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
.text ends
end
