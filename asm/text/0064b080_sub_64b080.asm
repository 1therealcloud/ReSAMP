.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAnimManager__AddAnimation:near
extern _ZN14CDamageManager13SetDoorStatusEij:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN34CTaskSimpleCarCloseDoorFromOutside35FinishAnimCarCloseDoorFromOutsideCBEP21CAnimBlendAssociationPv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPad9GetTargetEv:near
extern _ZNK14CDamageManager13GetDoorStatusEi:near
extern _ZNK14CDamageManager15GetEngineStatusEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern fOne:byte
extern sub_616920:near
extern sub_646600:near
extern unk_858cdc:byte
public sub_64b080
public loc_64b097
public loc_64b09a
public loc_64b0c7
public loc_64b0ca
public loc_64b0ea
public loc_64b173
public loc_64b181
public loc_64b185
public loc_64b1a8
public loc_64b1f2
public loc_64b203
public loc_64b23a
public loc_64b260
public loc_64b26e
.text segment byte public use32 'CODE'
sub_64b080:
sub esp, 010h
push ebp
mov ebp, dword ptr [esp + 018h]
mov eax, dword ptr [ebp + 014h]
test eax, eax
push esi
mov esi, ecx
je short loc_64b097
add eax, 030h
jmp short loc_64b09a
loc_64b097:
lea eax, [ebp + 4]
loc_64b09a:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 0Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 010h], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 0Ch]
push ecx
mov dword ptr [esp + 018h], eax
call near ptr sub_616920
mov eax, dword ptr [ebp + 014h]
add esp, 4
test eax, eax
je short loc_64b0c7
add eax, 030h
jmp short loc_64b0ca
loc_64b0c7:
lea eax, [ebp + 4]
loc_64b0ca:
fld dword ptr [eax + 8]
fsub dword ptr ds:[fOne]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_64b0ea
mov byte ptr [esi + 8], 1
pop esi
pop ebp
add esp, 010h
ret 4
loc_64b0ea:
mov edx, dword ptr [esi + 010h]
mov byte ptr [edx + 0B8h], 0
mov eax, dword ptr [esi + 010h]
fld dword ptr [eax + 044h]
add eax, 044h
fadd dword ptr ds:[unk_858cdc]
push ebx
push edi
mov ecx, ebp
fstp dword ptr [eax]
fld dword ptr [eax + 4]
fadd dword ptr ds:[unk_858cdc]
fstp dword ptr [eax + 4]
fld dword ptr [eax + 8]
fadd dword ptr ds:[unk_858cdc]
fstp dword ptr [eax + 8]
mov eax, dword ptr [esi + 010h]
fld dword ptr [eax + 050h]
add eax, 050h
fadd dword ptr ds:[unk_858cdc]
fstp dword ptr [eax]
fld dword ptr [eax + 4]
fadd dword ptr ds:[unk_858cdc]
fstp dword ptr [eax + 4]
fld dword ptr [eax + 8]
fadd dword ptr ds:[unk_858cdc]
fstp dword ptr [eax + 8]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_64b26e
mov eax, dword ptr [ebp + 0598h]
sub eax, 0
je short loc_64b173
dec eax
jne short loc_64b181
push 1
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov edi, eax
jmp short loc_64b185
loc_64b173:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov edi, eax
jmp short loc_64b185
loc_64b181:
mov edi, dword ptr [esp + 024h]
loc_64b185:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 0590h]
xor bl, bl
test ecx, ecx
jne short loc_64b1a8
lea ecx, [eax + 05A0h]
call near ptr _ZNK14CDamageManager15GetEngineStatusEv
cmp eax, 0E1h
jb short loc_64b1a8
mov bl, 1
loc_64b1a8:
cmp word ptr [edi + 010Eh], 0
jne short loc_64b1f2
mov eax, dword ptr [esi + 010h]
cmp dword ptr [eax + 04F8h], 6
je short loc_64b1f2
mov ecx, edi
call near ptr _ZN4CPad9GetTargetEv
test al, al
jne short loc_64b203
cmp word ptr [edi], 0
jne short loc_64b203
cmp word ptr [edi + 2], 0
jne short loc_64b203
cmp word ptr [edi + 010h], 0
jne short loc_64b203
cmp word ptr [edi + 012h], 0
jne short loc_64b203
cmp word ptr [edi + 014h], 0
jne short loc_64b203
cmp word ptr [edi + 016h], 0
jne short loc_64b203
loc_64b1f2:
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + 0490h]
test eax, eax
jne short loc_64b203
test bl, bl
je short loc_64b26e
loc_64b203:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 0590h]
test ecx, ecx
jne short loc_64b260
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [eax + 05A0h]
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
test eax, eax
je short loc_64b23a
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 010h]
push eax
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
cmp eax, 2
jne short loc_64b260
loc_64b23a:
mov ecx, dword ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 010h]
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 010h]
inc eax
push eax
push edx
add ecx, 05A0h
call near ptr _ZN14CDamageManager13SetDoorStatusEij
loc_64b260:
pop edi
pop ebx
mov byte ptr [esi + 8], 1
pop esi
pop ebp
add esp, 010h
ret 4
loc_64b26e:
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 014h]
push ecx
mov ecx, esi
call near ptr sub_646600
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [ebp + 018h]
push edx
push eax
push ecx
call near ptr CAnimManager__AddAnimation
add esp, 0Ch
push esi
push offset _ZN34CTaskSimpleCarCloseDoorFromOutside35FinishAnimCarCloseDoorFromOutsideCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop edi
pop ebx
pop esi
pop ebp
add esp, 010h
ret 4
db 090h
.text ends
end
