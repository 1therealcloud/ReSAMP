.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed12CanBeDeletedEv:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN11CPopulation27RemovePedsIfThePoolGetsFullEv
public loc_616330
public loc_616337
public loc_61633c
public loc_616370
public loc_6163a1
public loc_6163af
public loc_6163b4
public loc_6163f1
public loc_6163f3
public loc_616416
public loc_61641a
.text segment byte public use32 'CODE'
_ZN11CPopulation27RemovePedsIfThePoolGetsFullEv:
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
and eax, 7
sub esp, 8
cmp al, 5
jne near ptr loc_61641a
push ebx
push ebp
mov ebp, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov ecx, dword ptr [ebp + 8]
push esi
xor esi, esi
xor eax, eax
test ecx, ecx
push edi
jle short loc_61633c
mov edx, dword ptr [ebp + 4]
jmp short loc_616330
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_616330:
cmp byte ptr [edx + eax*1], 0
js short loc_616337
inc esi
loc_616337:
inc eax
cmp eax, ecx
jl short loc_616330
loc_61633c:
mov edx, ecx
sub edx, esi
cmp edx, 8
jge near ptr loc_616416
mov edi, ecx
test edi, edi
mov dword ptr [esp + 014h], 04B189680h
mov dword ptr [esp + 010h], 0
je near ptr loc_616416
mov ebx, edi
imul ebx, ebx, 07C4h
jmp short loc_616370
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_616370:
mov eax, dword ptr [ebp + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebx, 07C4h
test cl, cl
js short loc_6163f3
mov esi, dword ptr [ebp]
add esi, ebx
je short loc_6163f3
mov ecx, esi
call near ptr _ZN4CPed12CanBeDeletedEv
test al, al
je short loc_6163f3
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_6163a1
lea ecx, [esi + 4]
loc_6163a1:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_6163af
add eax, 030h
jmp short loc_6163b4
loc_6163af:
mov eax, offset unk_b6f02c
loc_6163b4:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_6163f1
fstp dword ptr [esp + 014h]
mov dword ptr [esp + 010h], esi
jmp short loc_6163f3
loc_6163f1:
fstp st(0)
loc_6163f3:
test edi, edi
jne near ptr loc_616370
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_616416
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [ecx]
add esp, 4
push 1
call dword ptr [edx]
loc_616416:
pop edi
pop esi
pop ebp
pop ebx
loc_61641a:
add esp, 8
ret
db 090h,090h
.text ends
end
