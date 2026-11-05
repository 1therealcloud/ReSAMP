.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern dummy_65EF30:near
extern dummy_65F3A0:near
extern fZero:byte
extern sub_669690:near
extern sub_66edc0:near
public CTask_8700A8__m28
public loc_671ad8
public loc_671af4
public loc_671b46
public loc_671b9b
public loc_671ba0
public loc_671ba8
public loc_671c2e
public loc_671c70
public loc_671c9a
public loc_671ca7
.text segment byte public use32 'CODE'
CTask_8700A8__m28:
push esi
mov esi, ecx
test byte ptr [esi + 04Ch], 4
je short loc_671ad8
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 02C0h
je short loc_671ad8
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 024h]
pop esi
ret 4
loc_671ad8:
mov al, byte ptr [esi + 048h]
test al, al
push edi
je short loc_671b46
mov al, byte ptr [esi + 049h]
test al, al
je short loc_671af4
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 040h], ecx
mov byte ptr [esi + 049h], 0
loc_671af4:
mov eax, dword ptr [esi + 040h]
mov edx, dword ptr [esi + 044h]
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, eax
cmp edi, edx
sbb al, al
inc al
test al, al
je short loc_671b46
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0CBh
je short loc_671b46
mov ecx, dword ptr [esi + 8]
mov edi, dword ptr [esp + 0Ch]
mov edx, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [edx + 018h]
test al, al
je near ptr loc_671ca7
push edi
push 0CBh
mov ecx, esi
call near ptr sub_669690
pop edi
pop esi
ret 4
loc_671b46:
mov eax, dword ptr [esi + 04Ch]
test al, 8
je near ptr loc_671ca7
test al, 020h
mov edi, dword ptr [esp + 0Ch]
je near ptr loc_671c2e
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 039Eh
jne near ptr loc_671c2e
push 1
push edi
mov ecx, esi
call near ptr sub_66edc0
fst dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_671b9b
mov ecx, dword ptr [esi + 018h]
push ecx
call near ptr dummy_65EF30
fstp dword ptr [esp + 010h]
add esp, 4
loc_671b9b:
mov edx, dword ptr [esp + 0Ch]
push edx
loc_671ba0:
mov ecx, dword ptr [esi + 8]
call near ptr dummy_65F3A0
loc_671ba8:
mov eax, dword ptr [esi + 04Ch]
test al, 010h
je near ptr loc_671ca7
test al, 020h
jne near ptr loc_671ca7
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0387h
je near ptr loc_671ca7
push 1
push edi
mov ecx, esi
call near ptr sub_66edc0
fst dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne near ptr loc_671ca7
mov ecx, dword ptr [esi + 04Ch]
and ecx, 0FFFFFFAFh
or ecx, 020h
mov dword ptr [esi + 04Ch], ecx
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 039Eh
je near ptr loc_671c9a
push edi
push 039Eh
mov ecx, esi
call near ptr sub_669690
mov esi, eax
mov eax, dword ptr [esp + 0Ch]
push eax
mov ecx, esi
call near ptr dummy_65F3A0
pop edi
mov eax, esi
pop esi
ret 4
loc_671c2e:
test byte ptr [esi + 04Ch], 040h
je near ptr loc_671ba8
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 039Eh
jne near ptr loc_671ba8
push 0
push edi
mov ecx, esi
call near ptr sub_66edc0
fst dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_671c70
mov ecx, dword ptr [esp + 0Ch]
push ecx
jmp near ptr loc_671ba0
loc_671c70:
and dword ptr [esi + 04Ch], 0FFFFFFBFh
mov edx, dword ptr [esi + 018h]
push edx
call near ptr dummy_65EF30
fstp dword ptr [esp]
mov ecx, dword ptr [esi + 8]
call near ptr dummy_65F3A0
push edi
push 0384h
mov ecx, esi
call near ptr sub_669690
pop edi
pop esi
ret 4
loc_671c9a:
mov ecx, dword ptr [esp + 0Ch]
push ecx
mov ecx, dword ptr [esi + 8]
call near ptr dummy_65F3A0
loc_671ca7:
mov eax, dword ptr [esi + 8]
pop edi
pop esi
ret 4
db 090h
.text ends
end
