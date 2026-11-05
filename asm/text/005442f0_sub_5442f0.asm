.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__GetMatrix:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CMatrix16ResetOrientationEv:near
extern _ZN7CMatrix7RotateXEf:near
extern _ZN7CMatrix7RotateZEf:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _eh_handler_5442f0:near
extern sub_411a80:near
extern sub_4185c0:near
extern unk_858b8c:byte
extern unk_863c08:byte
extern unk_b9acd0:byte
public sub_5442f0
public loc_5443bd
public loc_5443cf
public loc_5443d6
public loc_5443d8
public loc_54441b
public loc_5444e4
public loc_5444ff
public loc_54450a
public loc_544554
public loc_5445a1
public loc_54460f
.text segment byte public use32 'CODE'
sub_5442f0:
push -1
push offset _eh_handler_5442f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0B0h
push ebx
push ebp
push esi
xor ebx, ebx
mov esi, ecx
push edi
mov edi, dword ptr [esi + 0FCh]
mov dword ptr [esp + 0B8h], ebx
mov dword ptr [esp + 0BCh], ebx
mov dword ptr [esp + 0C8h], ebx
mov dword ptr [esp + 070h], ebx
mov dword ptr [esp + 074h], ebx
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 2
mov byte ptr [esp + 0C8h], 1
jne near ptr loc_5444ff
cmp edi, ebx
je near ptr loc_5444ff
mov cl, byte ptr [edi + 036h]
and cl, 7
db 03Ah,0C8h ; cmp cl, al
jne near ptr loc_5444ff
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov ebx, eax
mov ebp, dword ptr [ebx + 02Ch]
test ebp, ebp
je near ptr loc_5444e4
movsx edx, byte ptr [ebp + 6]
push 0
push 0
mov byte ptr [ebp + 6], 0
mov eax, dword ptr [esi + 014h]
push 0
push offset unk_b9acd0
mov ecx, edi
mov dword ptr [esp + 038h], edx
mov dword ptr [esp + 03Ch], eax
call near ptr _ZN7CEntity11GetColModelEv
push eax
mov ecx, edi
call near ptr CPlaceable__GetMatrix
mov ecx, dword ptr [esp + 040h]
push eax
push ebx
push ecx
call near ptr sub_4185c0
add esp, 020h
test eax, eax
je short loc_5443bd
mov dword ptr [esi + 0128h], edi
jmp short loc_5443cf
loc_5443bd:
cmp dword ptr [esi + 0128h], edi
jne short loc_5443cf
mov dword ptr [esi + 0128h], 0
loc_5443cf:
mov dl, byte ptr [esp + 028h]
mov byte ptr [ebp + 6], dl
loc_5443d6:
xor ebx, ebx
loc_5443d8:
lea ecx, [esp + 078h]
call near ptr _ZN7CMatrix16ResetOrientationEv
mov eax, dword ptr [esp + 0D4h]
push eax
lea ecx, [esp + 07Ch]
call near ptr _ZN7CMatrix7RotateZEf
mov ecx, dword ptr [esp + 0D0h]
push ecx
lea ecx, [esp + 07Ch]
call near ptr _ZN7CMatrix7RotateXEf
cmp dword ptr [edi + 014h], ebx
jne short loc_54441b
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [edi + 014h]
push edx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_54441b:
mov edi, dword ptr [edi + 014h]
push edi
lea ecx, [esp + 034h]
call near ptr _ZN7CMatrixaSERKS_
lea eax, [esp + 078h]
push eax
lea ecx, [esp + 034h]
call near ptr sub_411a80
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 0D8h]
mov ecx, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 044h]
mov eax, dword ptr [esp + 048h]
mov dword ptr [esp + 01Ch], ecx
fstp dword ptr [esp + 01Ch]
mov dword ptr [esp + 020h], edx
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 0D8h]
mov dword ptr [esp + 024h], eax
push esi
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 0DCh]
fstp dword ptr [esp + 028h]
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
push ebx
mov ecx, esi
call dword ptr [edx + 010h]
mov edi, dword ptr [esi + 040h]
and edi, 0FDFFFFFFh
push esi
mov dword ptr [esi + 040h], edi
call near ptr _ZN6CWorld3AddEP7CEntity
mov ecx, dword ptr [esi + 040h]
add esp, 4
test cl, 4
je near ptr loc_544554
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 4
jne short loc_54450a
mov edx, dword ptr [esi + 0160h]
fld dword ptr [edx]
fcomp dword ptr ds:[unk_863c08]
fnstsw ax
test ah, 5
jp short loc_54450a
and ecx, 0FFFFFFFBh
mov dword ptr [esi + 040h], ecx
mov ecx, dword ptr [edx]
mov dword ptr [esi + 08Ch], ecx
mov edx, dword ptr [edx + 4]
mov dword ptr [esi + 090h], edx
jmp short loc_544554
loc_5444e4:
cmp dword ptr [esi + 0128h], edi
jne near ptr loc_5443d6
mov dword ptr [esi + 0128h], 0
jmp near ptr loc_5443d6
loc_5444ff:
mov dword ptr [esi + 0128h], edi
jmp near ptr loc_5443d8
loc_54450a:
lea eax, [esi + 050h]
or ecx, 8
mov edi, eax
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [esp + 010h]
mov dword ptr [edi], eax
mov dword ptr [esi + 040h], ecx
mov dword ptr [esp + 014h], 0
mov ecx, dword ptr [esp + 014h]
mov dword ptr [edi + 4], ecx
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
mov dword ptr [edi + 8], edx
lea edi, [esi + 044h]
mov dword ptr [edi], eax
mov dword ptr [edi + 4], ecx
mov dword ptr [edi + 8], edx
mov byte ptr [esp + 0DCh], 0
loc_544554:
test byte ptr [esi + 040h], 4
jne short loc_5445a1
mov ecx, dword ptr [esi + 0FCh]
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 1
jbe short loc_5445a1
cmp al, 5
jae short loc_5445a1
fld dword ptr [esp + 01Ch]
lea eax, [esi + 044h]
add ecx, 044h
mov edi, dword ptr [ecx]
mov edx, eax
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], edi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [esp + 020h]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fld dword ptr [esp + 024h]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
loc_5445a1:
mov al, byte ptr [esp + 0DCh]
test al, al
je short loc_54460f
fld dword ptr [esp + 024h]
sub esp, 0Ch
fmul dword ptr ds:[unk_858b8c]
mov edx, esp
fld dword ptr [esp + 02Ch]
sub esp, 0Ch
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx], eax
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [edx + 4], ecx
fstp dword ptr [esp + 030h]
mov eax, dword ptr [esp + 030h]
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 038h]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_54460f:
mov dword ptr [esi + 0FCh], ebx
mov dword ptr [esi + 0124h], ebx
mov dword ptr [esi + 0118h], ebx
mov dword ptr [esi + 011Ch], ebx
mov dword ptr [esi + 0120h], ebx
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [esp + 010h]
add esi, 0100h
mov dword ptr [esi], eax
mov dword ptr [esp + 014h], 0
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esi + 4], ecx
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
lea ecx, [esp + 030h]
mov dword ptr [esi + 8], edx
mov byte ptr [esp + 0C8h], 0
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 078h]
mov dword ptr [esp + 0C8h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 0C0h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0BCh
ret 010h
db 090h
.text ends
end
