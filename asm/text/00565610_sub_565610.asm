.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CFireManager9StartFireEP7CEntityS1_fhja:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZNK4CPed8IsPlayerEv:near
extern fZero:byte
extern gFireManager:byte
extern unk_858c80:byte
public sub_565610
public loc_565639
public loc_565640
public loc_5656a6
public loc_5656c4
public loc_5656cf
public loc_5656d6
public loc_5656dd
public loc_565702
public loc_56570c
public loc_565729
public loc_565733
public loc_56573a
public loc_565740
public loc_565765
public loc_565783
public loc_56578e
public loc_565795
public loc_56579c
public loc_5657c9
public loc_5657e3
public loc_5657ee
.text segment byte public use32 'CODE'
sub_565610:
sub esp, 0Ch
mov eax, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push ebx
mov ebx, dword ptr [eax + 8]
test ebx, ebx
mov dword ptr [esp + 0Ch], eax
je near ptr loc_5657ee
push ebp
push esi
mov ebp, ebx
push edi
imul ebp, ebp, 07C4h
mov edi, dword ptr [esp + 030h]
jmp short loc_565640
loc_565639:
mov eax, dword ptr [esp + 018h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_565640:
mov ecx, dword ptr [eax + 4]
mov dl, byte ptr [ebx + ecx*1 - 1]
dec ebx
sub ebp, 07C4h
test dl, dl
js near ptr loc_5657e3
mov esi, dword ptr [eax]
add esi, ebp
je near ptr loc_5657e3
cmp dword ptr [esi + 0530h], 037h
je near ptr loc_5657e3
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne near ptr loc_5657e3
mov eax, dword ptr [esi + 0730h]
test eax, eax
jne near ptr loc_5657e3
mov edx, dword ptr [esi + 040h]
test edx, 080000h
jne near ptr loc_5657e3
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_5656a6
lea eax, [esi + 4]
loc_5656a6:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ecx + 030h]
jp short loc_5656cf
test ecx, ecx
jne short loc_5656c4
lea eax, [esi + 4]
loc_5656c4:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 028h]
fchs
jmp short loc_5656dd
loc_5656cf:
test ecx, ecx
jne short loc_5656d6
lea eax, [esi + 4]
loc_5656d6:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 028h]
loc_5656dd:
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 5
jp near ptr loc_5657e3
cmp esi, edi
mov dword ptr [esp + 010h], 03F800000h
jne short loc_565702
mov dword ptr [esp + 010h], 03F000000h
loc_565702:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_56570c
lea eax, [esi + 4]
loc_56570c:
fld dword ptr [eax]
fsub dword ptr [esp + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ecx + 030h]
jp short loc_565733
test ecx, ecx
jne short loc_565729
lea eax, [esi + 4]
loc_565729:
fld dword ptr [eax]
fsub dword ptr [esp + 020h]
fchs
jmp short loc_565740
loc_565733:
test ecx, ecx
jne short loc_56573a
lea eax, [esi + 4]
loc_56573a:
fld dword ptr [eax]
fsub dword ptr [esp + 020h]
loc_565740:
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 02Ch]
fstp dword ptr [esp + 014h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp near ptr loc_5657e3
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_565765
lea eax, [esi + 4]
loc_565765:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ecx + 030h]
jp short loc_56578e
test ecx, ecx
jne short loc_565783
lea eax, [esi + 4]
loc_565783:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 024h]
fchs
jmp short loc_56579c
loc_56578e:
test ecx, ecx
jne short loc_565795
lea eax, [esi + 4]
loc_565795:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 024h]
loc_56579c:
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_5657e3
test edx, 0400000h
je short loc_5657c9
test edi, edi
je short loc_5657c9
mov dl, byte ptr [edi + 036h]
and dl, 7
cmp dl, 3
jne short loc_5657e3
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_5657e3
loc_5657c9:
push 2
push 01B58h
push 1
push 03F4CCCCDh
push edi
push esi
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager9StartFireEP7CEntityS1_fhja
loc_5657e3:
test ebx, ebx
jne near ptr loc_565639
pop edi
pop esi
pop ebp
loc_5657ee:
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
