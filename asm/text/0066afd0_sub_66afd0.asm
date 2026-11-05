.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_85B0F8__constructor:near
extern _CEvent_85B0F8__destructor:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _eh_handler_66afd0:near
extern fZero:byte
extern sub_66af60:near
extern unk_858b58:byte
extern unk_86fcd8:byte
public sub_66afd0
public loc_66b001
public loc_66b010
public loc_66b06a
public loc_66b127
public loc_66b12d
public loc_66b138
.text segment byte public use32 'CODE'
sub_66afd0:
push -1
push offset _eh_handler_66afd0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 014h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 034h]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov dword ptr [esp + 010h], ecx
lea ebp, [eax + 030h]
jne short loc_66b001
lea ebp, [edi + 4]
loc_66b001:
mov eax, dword ptr [edi + 047Ch]
mov dword ptr [esp + 034h], eax
xor ebx, ebx
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_66b010:
mov ecx, dword ptr [esp + 034h]
mov esi, dword ptr [ecx + ebx*4 + 0E0h]
inc ebx
test esi, esi
je near ptr loc_66b12d
cmp esi, dword ptr [edi + 058Ch]
je near ptr loc_66b12d
mov edx, dword ptr [esi + 0384h]
cmp dword ptr [edx + 0D8h], 09C40h
jbe near ptr loc_66b12d
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[unk_858b58]
fnstsw ax
test ah, 041h
jne near ptr loc_66b12d
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_66b06a
lea ecx, [esi + 4]
loc_66b06a:
fld dword ptr [ecx]
fsub dword ptr [ebp]
fld dword ptr [ecx + 4]
fsub dword ptr [ebp + 4]
fld dword ptr [ecx + 8]
fsub dword ptr [ebp + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr ds:[unk_86fcd8]
fmul dword ptr ds:[unk_86fcd8]
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_66b127
mov eax, dword ptr [edi + 014h]
fmul dword ptr [eax + 018h]
fxch st(1)
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_66b12d
push 0
push 0
push 0
push 1
push 0
push 0
push 1
push ecx
push ebp
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
je short loc_66b12d
push esi
lea ecx, [esp + 018h]
call near ptr _CEvent_85B0F8__constructor
mov eax, dword ptr [edi + 047Ch]
push 0
lea ecx, [esp + 018h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 034h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
mov ecx, dword ptr [esp + 010h]
push edi
call near ptr sub_66af60
lea ecx, [esp + 014h]
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
call near ptr _CEvent_85B0F8__destructor
mov al, 1
jmp short loc_66b138
loc_66b127:
fstp st(0)
fstp st(0)
fstp st(0)
loc_66b12d:
cmp ebx, 010h
jl near ptr loc_66b010
xor al, al
loc_66b138:
mov ecx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
db 090h,090h,090h
.text ends
end
