.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__OperatorMinus:near
extern _Z22GetPedAttractorManagerv:near
extern sub_5ec850:near
extern unk_86e104:byte
public CTaskComplexUseEffectRunning__m18
public loc_632367
public loc_632373
public loc_632376
public loc_6323c3
public loc_6323c6
public loc_6323fc
public loc_6323fd
public loc_632408
.text segment byte public use32 'CODE'
CTaskComplexUseEffectRunning__m18:
mov edx, dword ptr [esp + 8]
sub esp, 0Ch
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
push edi
mov edi, dword ptr [esp + 024h]
push edi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edx
push ebp
call dword ptr [eax + 018h]
test al, al
je near ptr loc_632408
mov eax, dword ptr [esi + 014h]
push eax
push ebp
call near ptr _Z22GetPedAttractorManagerv
mov ecx, eax
call near ptr sub_5ec850
xor eax, eax
cmp edi, eax
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], eax
je near ptr loc_6323fd
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0393h
jne near ptr loc_6323fd
mov eax, dword ptr [edi]
push ebx
mov ebx, dword ptr [esi + 8]
mov ecx, edi
add ebx, 010h
call dword ptr [eax + 4]
cmp eax, 2
je short loc_632367
cmp eax, 3
jne near ptr loc_6323fc
loc_632367:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_632373
lea ebp, [eax + 030h]
jmp short loc_632376
loc_632373:
add ebp, 4
loc_632376:
fld dword ptr [ebp]
mov dword ptr [esp + 018h], 0
fsub dword ptr [ebx]
fstp dword ptr [esp + 010h]
fld dword ptr [ebp + 4]
fsub dword ptr [ebx + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_86e104]
fnstsw ax
test ah, 5
jp short loc_6323fc
mov edi, dword ptr [edi + 014h]
test edi, edi
je short loc_6323fc
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6323c3
add eax, 030h
jmp short loc_6323c6
loc_6323c3:
lea eax, [edi + 4]
loc_6323c6:
push ebx
push eax
lea ecx, [esp + 018h]
call near ptr CVector__OperatorMinus
lea ecx, [esp + 010h]
mov dword ptr [esp + 018h], 0
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_86e104]
fnstsw ax
test ah, 5
jp short loc_6323fc
cmp dword ptr [edi + 0534h], 1
jne short loc_6323fc
mov byte ptr [esi + 020h], 1
loc_6323fc:
pop ebx
loc_6323fd:
pop edi
pop esi
mov al, 1
pop ebp
add esp, 0Ch
ret 0Ch
loc_632408:
pop edi
pop esi
xor al, al
pop ebp
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
