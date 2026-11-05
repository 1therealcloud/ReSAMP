.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _rwSetHierarchyRoot:near
public _Z15RwFrameAddChildP7RwFrameS0_
public loc_7f0b29
public loc_7f0b33
public loc_7f0b3f
public loc_7f0b4b
public loc_7f0b6c
public loc_7f0b80
public loc_7f0be0
public loc_7f0bf3
public loc_7f0c22
public loc_7f0c36
public loc_7f0c55
public loc_7f0cb5
.text segment byte public use32 'CODE'
_Z15RwFrameAddChildP7RwFrameS0_:
mov ecx, dword ptr [esp + 8]
push esi
push edi
mov eax, dword ptr [ecx + 4]
test eax, eax
je near ptr loc_7f0bf3
mov edx, dword ptr [eax + 098h]
cmp edx, ecx
jne short loc_7f0b29
mov edx, dword ptr [ecx + 09Ch]
mov dword ptr [eax + 098h], edx
jmp short loc_7f0b4b
loc_7f0b29:
mov eax, dword ptr [edx + 09Ch]
cmp eax, ecx
je short loc_7f0b3f
loc_7f0b33:
mov edx, eax
mov eax, dword ptr [edx + 09Ch]
cmp eax, ecx
jne short loc_7f0b33
loc_7f0b3f:
mov eax, dword ptr [ecx + 09Ch]
mov dword ptr [edx + 09Ch], eax
loc_7f0b4b:
mov edx, dword ptr [ecx + 098h]
mov dword ptr [ecx + 4], 0
test edx, edx
mov dword ptr [ecx + 09Ch], 0
mov dword ptr [ecx + 0A0h], ecx
je short loc_7f0b80
loc_7f0b6c:
push ecx
push edx
call near ptr _rwSetHierarchyRoot
mov edx, dword ptr [edx + 09Ch]
add esp, 8
test edx, edx
jne short loc_7f0b6c
loc_7f0b80:
mov edx, dword ptr [ecx + 0A0h]
xor eax, eax
mov al, byte ptr [edx + 3]
test al, 3
jne short loc_7f0be0
mov esi, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr [esi + 0BCh]
mov dword ptr [edx + 8], esi
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr [ecx + 0A0h]
add edx, 0BCh
mov dword ptr [esi + 0Ch], edx
mov esi, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [ecx + 0A0h]
mov esi, dword ptr [esi + 0BCh]
add edx, 8
mov dword ptr [esi + 4], edx
mov edx, dword ptr [ecx + 0A0h]
mov esi, dword ptr ds:[_RwEngineInstance]
add edx, 8
mov dword ptr [esi + 0BCh], edx
loc_7f0be0:
mov edx, dword ptr [ecx + 0A0h]
or al, 3
mov byte ptr [edx + 3], al
mov al, byte ptr [ecx + 3]
or al, 0Ch
mov byte ptr [ecx + 3], al
loc_7f0bf3:
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 098h]
mov dword ptr [ecx + 09Ch], eax
mov dword ptr [esi + 098h], ecx
mov edx, dword ptr [ecx + 098h]
mov dword ptr [ecx + 4], esi
mov edi, dword ptr [esi + 0A0h]
test edx, edx
mov dword ptr [ecx + 0A0h], edi
je short loc_7f0c36
loc_7f0c22:
push edi
push edx
call near ptr _rwSetHierarchyRoot
mov edx, dword ptr [edx + 09Ch]
add esp, 8
test edx, edx
jne short loc_7f0c22
loc_7f0c36:
test byte ptr [ecx + 3], 3
je short loc_7f0c55
mov edx, dword ptr [ecx + 0Ch]
mov eax, dword ptr [ecx + 8]
mov dword ptr [edx], eax
mov edx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 4], eax
mov al, byte ptr [ecx + 3]
and al, 0FCh
mov byte ptr [ecx + 3], al
loc_7f0c55:
mov edx, dword ptr [ecx + 0A0h]
xor eax, eax
mov al, byte ptr [edx + 3]
test al, 3
jne short loc_7f0cb5
mov edi, dword ptr ds:[_RwEngineInstance]
mov edi, dword ptr [edi + 0BCh]
mov dword ptr [edx + 8], edi
mov edx, dword ptr ds:[_RwEngineInstance]
mov edi, dword ptr [ecx + 0A0h]
add edx, 0BCh
mov dword ptr [edi + 0Ch], edx
mov edi, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [ecx + 0A0h]
mov edi, dword ptr [edi + 0BCh]
add edx, 8
mov dword ptr [edi + 4], edx
mov edx, dword ptr [ecx + 0A0h]
mov edi, dword ptr ds:[_RwEngineInstance]
add edx, 8
mov dword ptr [edi + 0BCh], edx
loc_7f0cb5:
mov edx, dword ptr [ecx + 0A0h]
or al, 3
pop edi
mov byte ptr [edx + 3], al
mov al, byte ptr [ecx + 3]
or al, 0Ch
mov byte ptr [ecx + 3], al
mov eax, esi
pop esi
ret
db 090h,090h,090h
.text ends
end
