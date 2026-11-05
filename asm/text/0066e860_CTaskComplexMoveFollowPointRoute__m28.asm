.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_65EF30:near
extern dummy_65F3A0:near
extern fZero:byte
extern sub_669090:near
extern sub_66e710:near
extern unk_86c938:byte
public CTaskComplexMoveFollowPointRoute__m28
public loc_66e879
public loc_66e893
public loc_66e89a
public loc_66e8b6
public loc_66e8d5
public loc_66e926
public loc_66e92b
public loc_66e933
public loc_66e9a6
public loc_66e9e4
public loc_66ea13
public loc_66ea20
.text segment byte public use32 'CODE'
CTaskComplexMoveFollowPointRoute__m28:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 02C0h
jne short loc_66e879
mov eax, dword ptr [esi + 8]
pop esi
ret 4
loc_66e879:
mov eax, dword ptr ds:[unk_86c938]
push edi
mov edi, dword ptr [esp + 0Ch]
mov ecx, dword ptr [edi + 047Ch]
mov edx, dword ptr [ecx + 0274h]
cmp edx, eax
jle short loc_66e89a
loc_66e893:
pop edi
xor eax, eax
pop esi
ret 4
loc_66e89a:
mov eax, dword ptr [esi + 020h]
cmp dword ptr [eax], 0
jle short loc_66e893
mov eax, dword ptr [esi + 028h]
test al, 2
je short loc_66e8b6
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 024h]
pop edi
pop esi
ret 4
loc_66e8b6:
test al, 8
je short loc_66e8d5
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0C8h
jne short loc_66e8d5
and dword ptr [esi + 028h], 0FFFFFF8Fh
mov eax, dword ptr [esi + 8]
pop edi
pop esi
ret 4
loc_66e8d5:
mov eax, dword ptr [esi + 028h]
test al, 8
je near ptr loc_66ea20
test al, 020h
je near ptr loc_66e9a6
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 039Eh
jne near ptr loc_66e9a6
push 1
push edi
mov ecx, esi
call near ptr sub_66e710
fst dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_66e926
mov eax, dword ptr [esi + 014h]
push eax
call near ptr dummy_65EF30
fstp dword ptr [esp + 010h]
add esp, 4
loc_66e926:
mov ecx, dword ptr [esp + 0Ch]
push ecx
loc_66e92b:
mov ecx, dword ptr [esi + 8]
call near ptr dummy_65F3A0
loc_66e933:
mov eax, dword ptr [esi + 028h]
test al, 010h
je near ptr loc_66ea20
test al, 020h
jne near ptr loc_66ea20
push 1
push edi
mov ecx, esi
call near ptr sub_66e710
fst dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne near ptr loc_66ea20
mov edx, dword ptr [esi + 028h]
mov ecx, dword ptr [esi + 8]
and edx, 0FFFFFFAFh
or edx, 020h
mov dword ptr [esi + 028h], edx
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 039Eh
je near ptr loc_66ea13
push edi
push 039Eh
mov ecx, esi
call near ptr sub_669090
mov ecx, dword ptr [esp + 0Ch]
mov esi, eax
push ecx
mov ecx, esi
call near ptr dummy_65F3A0
pop edi
mov eax, esi
pop esi
ret 4
loc_66e9a6:
test byte ptr [esi + 028h], 040h
je short loc_66e933
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 039Eh
jne near ptr loc_66e933
push 0
push edi
mov ecx, esi
call near ptr sub_66e710
fst dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_66e9e4
mov eax, dword ptr [esp + 0Ch]
push eax
jmp near ptr loc_66e92b
loc_66e9e4:
mov eax, dword ptr [esi + 028h]
mov ecx, dword ptr [esi + 014h]
and eax, 0FFFFFFBFh
push ecx
mov dword ptr [esi + 028h], eax
call near ptr dummy_65EF30
fstp dword ptr [esp]
mov ecx, dword ptr [esi + 8]
call near ptr dummy_65F3A0
push edi
push 0384h
mov ecx, esi
call near ptr sub_669090
pop edi
pop esi
ret 4
loc_66ea13:
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esi + 8]
push edx
call near ptr dummy_65F3A0
loc_66ea20:
mov eax, dword ptr [esi + 8]
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
