.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexDie__ctor:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZTV15CTaskSimpleLand:byte
extern _eh_handler_679510:near
extern fZero:byte
extern unk_858c58:byte
public CTaskComplex_870520__m28
public loc_6795ab
public loc_6795e5
public loc_679620
public loc_67963c
public loc_679693
public loc_6796a9
.text segment byte public use32 'CODE'
CTaskComplex_870520__m28:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_679510
push eax
mov dword ptr fs:[0], esp
push ebx
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
mov eax, dword ptr [edi + 040h]
test ah, 1
mov esi, ecx
mov ebx, dword ptr [esi + 8]
je short loc_6795ab
mov al, byte ptr [esi + 021h]
test al, 2
jne short loc_6795ab
or al, 2
mov byte ptr [esi + 021h], al
mov ebx, dword ptr [edi + 0470h]
or ebx, 080000h
push 028h
mov dword ptr [edi + 0470h], ebx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je near ptr loc_679693
push 0
push 0
push 0
push 0
push 03F800000h
push 040800000h
push 08Ch
push 0
push 035h
mov ecx, eax
call near ptr CTaskComplexDie__ctor
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_6795ab:
mov al, byte ptr [esi + 021h]
test al, 1
je near ptr loc_6796a9
test al, 2
jne near ptr loc_6796a9
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 010h]
cmp eax, 0DAh
je near ptr loc_6796a9
fld dword ptr [edi + 04Ch]
fcomp dword ptr ds:[fZero]
fld dword ptr [edi + 04Ch]
fnstsw ax
test ah, 5
jp short loc_6795e5
fchs
loc_6795e5:
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jp near ptr loc_6796a9
mov dl, byte ptr [esi + 021h]
mov eax, dword ptr [esi + 018h]
or dl, 6
cmp eax, -1
mov byte ptr [esi + 021h], dl
mov ebx, 0C47A0000h
je short loc_679620
mov ecx, dword ptr [edi + 018h]
push eax
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_679620
mov dword ptr [eax + 01Ch], ebx
loc_679620:
mov esi, dword ptr [esi + 01Ch]
cmp esi, -1
je short loc_67963c
mov edx, dword ptr [edi + 018h]
push esi
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_67963c
mov dword ptr [eax + 01Ch], ebx
loc_67963c:
push 014h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 01Ch], esi
test esi, esi
mov dword ptr [esp + 014h], 1
je short loc_679693
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esi + 010h]
and al, 0FCh
or al, 4
mov byte ptr [esi + 010h], al
mov dword ptr [esi], offset _ZTV15CTaskSimpleLand
mov dword ptr [esi + 8], 0
mov dword ptr [esi + 0Ch], 018h
mov eax, esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_679693:
xor eax, eax
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_6796a9:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov eax, ebx
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h
.text ends
end
