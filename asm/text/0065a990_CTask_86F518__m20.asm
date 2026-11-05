.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:near
extern g_InterestingEvents:byte
extern sub_56cf20:near
extern sub_56d050:near
extern sub_658cc0:near
extern sub_658d20:near
extern sub_658db0:near
extern sub_65a020:near
extern unk_858ca0:byte
extern unk_86f448:byte
public CTask_86F518__m20
public loc_65a9c3
public loc_65a9e8
public loc_65a9f8
public loc_65a9fb
public loc_65aa0e
public loc_65aa2b
public loc_65aa3f
public loc_65aa53
public loc_65aa79
public loc_65aa7c
public loc_65aad4
public loc_65aaea
public loc_65ab16
public loc_65ab22
public loc_65ab25
public loc_65ab6a
public loc_65ab80
public loc_65ab8c
public loc_65ab8f
public loc_65abac
public loc_65abb5
public loc_65abd4
public loc_65abe2
.text segment byte public use32 'CODE'
CTask_86F518__m20:
sub esp, 0Ch
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 02BDh
jg near ptr loc_65aa53
je short loc_65a9c3
sub eax, 065h
je short loc_65a9e8
sub eax, 066h
je short loc_65aa0e
sub eax, 01F1h
jne near ptr loc_65abe2
loc_65a9c3:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [ecx + 046Ch]
test ah, 1
mov ecx, esi
je short loc_65aa3f
push 02C5h
call near ptr sub_658db0
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_65a9e8:
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_65a9f8
add eax, 030h
jmp short loc_65a9fb
loc_65a9f8:
lea eax, [edi + 4]
loc_65a9fb:
push eax
mov ecx, esi
call near ptr sub_658cc0
mov eax, dword ptr [esi + 018h]
test eax, eax
jne near ptr loc_65abac
loc_65aa0e:
mov al, byte ptr [esi + 014h]
test al, al
mov ecx, esi
je short loc_65aa2b
push 02BDh
call near ptr sub_658db0
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_65aa2b:
push 02BCh
call near ptr sub_658db0
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_65aa3f:
push 0390h
call near ptr sub_658db0
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_65aa53:
cmp eax, 02C0h
je near ptr loc_65aaea
cmp eax, 0387h
jne near ptr loc_65abe2
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_65aa79
add eax, 030h
jmp short loc_65aa7c
loc_65aa79:
lea eax, [ecx + 4]
loc_65aa7c:
fld dword ptr [eax]
fsub dword ptr [esi + 01Ch]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 020h]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 024h]
fstp dword ptr [esp + 010h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_86f448]
fnstsw ax
test ah, 041h
je short loc_65aad4
fld dword ptr [esp + 010h]
fabs
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
je short loc_65aad4
push 065h
mov ecx, esi
call near ptr sub_658db0
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_65aad4:
mov edx, dword ptr [esi + 018h]
push edx
push ecx
mov ecx, esi
call near ptr sub_65a020
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_65aaea:
mov edi, dword ptr [esp + 018h]
push edi
push 0Ch
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
mov al, byte ptr [esi + 014h]
test al, al
je short loc_65ab80
mov ecx, dword ptr [esi + 018h]
mov eax, dword ptr [ecx]
test eax, eax
je short loc_65ab16
mov dl, byte ptr [ecx + 4]
test dl, dl
jne near ptr loc_65abb5
loc_65ab16:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_65ab22
add eax, 030h
jmp short loc_65ab25
loc_65ab22:
lea eax, [edi + 4]
loc_65ab25:
push 1
push eax
mov dword ptr [esi + 018h], 0
call near ptr sub_56cf20
mov ecx, eax
call near ptr sub_56d050
test eax, eax
mov dword ptr [esi + 018h], eax
je short loc_65ab6a
mov byte ptr [eax + 4], 1
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
push ecx
push edi
mov ecx, esi
call near ptr sub_658d20
push 0387h
mov ecx, esi
call near ptr sub_658db0
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_65ab6a:
push 02BDh
mov ecx, esi
call near ptr sub_658db0
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_65ab80:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_65ab8c
add eax, 030h
jmp short loc_65ab8f
loc_65ab8c:
lea eax, [edi + 4]
loc_65ab8f:
push 1
push eax
mov dword ptr [esi + 018h], 0
call near ptr sub_56cf20
mov ecx, eax
call near ptr sub_56d050
test eax, eax
mov dword ptr [esi + 018h], eax
je short loc_65abd4
loc_65abac:
mov byte ptr [eax + 4], 1
mov edx, dword ptr [esi + 018h]
mov eax, dword ptr [edx]
loc_65abb5:
push eax
push edi
mov ecx, esi
call near ptr sub_658d20
push 0387h
mov ecx, esi
call near ptr sub_658db0
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_65abd4:
push 0CBh
mov ecx, esi
call near ptr sub_658db0
mov edi, eax
loc_65abe2:
mov eax, edi
pop edi
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h
.text ends
end
