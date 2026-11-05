.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _ZN7CCopPed10SetPartnerEPS_:near
extern _ZNK24CTaskComplexKillCriminal13CreateSubTaskEiP4CPedb:near
extern fZero:byte
extern sub_68c3c0:near
extern sub_68c6e0:near
extern unk_85a6e8:byte
public _ZN24CTaskComplexKillCriminal17CreateNextSubTaskEP4CPed
public loc_68e56b
public loc_68e586
public loc_68e5a9
public loc_68e5ab
public loc_68e5ea
public loc_68e600
public loc_68e603
public loc_68e60f
public loc_68e612
public loc_68e635
public loc_68e654
public loc_68e66a
public loc_68e685
public loc_68e69f
public loc_68e6ba
public loc_68e6d3
public loc_68e6f6
public loc_68e745
public loc_68e760
public loc_68e77b
public loc_68e7ce
public loc_68e7da
public loc_68e7dd
public loc_68e7e9
public loc_68e7ec
public loc_68e813
public loc_68e82e
public loc_68e86a
public loc_68e887
public loc_68e8a9
public loc_68e8b3
public loc_68e8c7
public loc_68e906
public loc_68e917
public loc_68e921
public loc_68e929
public loc_68e936
.text segment byte public use32 'CODE'
_ZN24CTaskComplexKillCriminal17CreateNextSubTaskEP4CPed:
sub esp, 018h
push ebx
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [esi + 010h]
mov edx, dword ptr [ecx]
mov ebx, dword ptr [eax + 07A8h]
push edi
xor edi, edi
call dword ptr [edx + 010h]
cmp eax, 02C0h
jg near ptr loc_68e82e
je near ptr loc_68e77b
sub eax, 02BCh
je near ptr loc_68e6f6
dec eax
jne near ptr loc_68e936
mov edi, dword ptr [esp + 02Ch]
mov eax, dword ptr [edi + 046Ch]
mov ebp, 0100h
db 085h,0C5h ; test ebp, eax
jne short loc_68e586
mov al, byte ptr [esi + 019h]
test al, al
mov byte ptr [esi + 01Ah], 1
jne short loc_68e56b
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_68e56b
fld dword ptr [eax + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je near ptr loc_68e66a
loc_68e56b:
push 0
push edi
push 0516h
mov ecx, esi
call near ptr _ZNK24CTaskComplexKillCriminal13CreateSubTaskEiP4CPedb
mov edi, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 4
loc_68e586:
test ebx, ebx
je short loc_68e5a9
fld dword ptr [ebx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp short loc_68e5a9
test dword ptr [ebx + 046Ch], ebp
jne short loc_68e5a9
xor bl, bl
jmp short loc_68e5ab
loc_68e5a9:
mov bl, 1
loc_68e5ab:
mov al, byte ptr [esi + 019h]
test al, al
jne near ptr loc_68e685
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je near ptr loc_68e685
fld dword ptr [ecx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp near ptr loc_68e685
test dword ptr [ecx + 046Ch], ebp
je short loc_68e5ea
mov eax, dword ptr [ecx + 058Ch]
test eax, eax
jne short loc_68e635
loc_68e5ea:
mov edx, dword ptr [edi + 058Ch]
test edx, edx
je short loc_68e66a
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_68e600
lea ecx, [eax + 030h]
jmp short loc_68e603
loc_68e600:
add ecx, 4
loc_68e603:
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_68e60f
add eax, 030h
jmp short loc_68e612
loc_68e60f:
lea eax, [edx + 4]
loc_68e612:
push ecx
push eax
lea eax, [esp + 018h]
push eax
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_85a6e8]
fnstsw ax
test ah, 041h
jne short loc_68e66a
loc_68e635:
test bl, bl
push 0
mov ecx, esi
push edi
je short loc_68e654
push 02D4h
call near ptr _ZNK24CTaskComplexKillCriminal13CreateSubTaskEiP4CPedb
mov edi, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 4
loc_68e654:
push 02C5h
call near ptr _ZNK24CTaskComplexKillCriminal13CreateSubTaskEiP4CPedb
mov edi, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 4
loc_68e66a:
push 0
push edi
push 03E8h
mov ecx, esi
call near ptr _ZNK24CTaskComplexKillCriminal13CreateSubTaskEiP4CPedb
mov edi, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 4
loc_68e685:
push 1
push edi
mov ecx, esi
call near ptr sub_68c3c0
test eax, eax
je short loc_68e6ba
push eax
mov ecx, esi
call near ptr sub_68c6e0
test al, al
je short loc_68e6ba
loc_68e69f:
push 1
push edi
push 03E8h
mov ecx, esi
call near ptr _ZNK24CTaskComplexKillCriminal13CreateSubTaskEiP4CPedb
mov edi, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 4
loc_68e6ba:
test dword ptr [edi + 046Ch], ebp
je short loc_68e6d3
mov eax, dword ptr [edi + 058Ch]
test eax, eax
je short loc_68e6d3
and byte ptr [eax + 042Dh], 07Fh
loc_68e6d3:
test bl, bl
push 0
mov ecx, esi
push edi
je near ptr loc_68e654
push 0516h
call near ptr _ZNK24CTaskComplexKillCriminal13CreateSubTaskEiP4CPedb
mov edi, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 4
loc_68e6f6:
mov ecx, dword ptr [esp + 02Ch]
mov eax, dword ptr [ecx + 046Ch]
test ah, 1
jne short loc_68e760
mov al, byte ptr [esi + 019h]
test al, al
mov byte ptr [esi + 01Ah], 1
jne short loc_68e745
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_68e745
fld dword ptr [eax + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_68e745
push 0
push ecx
push 03E8h
mov ecx, esi
call near ptr _ZNK24CTaskComplexKillCriminal13CreateSubTaskEiP4CPedb
mov edi, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 4
loc_68e745:
push 0
push ecx
push 0516h
mov ecx, esi
call near ptr _ZNK24CTaskComplexKillCriminal13CreateSubTaskEiP4CPedb
mov edi, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 4
loc_68e760:
push 0
push ecx
push 02C5h
mov ecx, esi
call near ptr _ZNK24CTaskComplexKillCriminal13CreateSubTaskEiP4CPedb
mov edi, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 4
loc_68e77b:
mov edi, dword ptr [esp + 02Ch]
mov eax, dword ptr [edi + 058Ch]
test eax, eax
je near ptr loc_68e66a
mov al, byte ptr [esi + 01Ah]
test al, al
jne near ptr loc_68e66a
mov al, byte ptr [esi + 019h]
test al, al
jne short loc_68e813
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_68e813
fld dword ptr [ecx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp short loc_68e813
mov eax, dword ptr [ecx + 046Ch]
test ah, 1
je short loc_68e7ce
mov eax, dword ptr [ecx + 058Ch]
test eax, eax
jne short loc_68e813
loc_68e7ce:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_68e7da
lea ecx, [eax + 030h]
jmp short loc_68e7dd
loc_68e7da:
add ecx, 4
loc_68e7dd:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_68e7e9
add eax, 030h
jmp short loc_68e7ec
loc_68e7e9:
lea eax, [edi + 4]
loc_68e7ec:
push ecx
push eax
lea ecx, [esp + 024h]
push ecx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_85a6e8]
fnstsw ax
test ah, 041h
jne near ptr loc_68e66a
loc_68e813:
push 0
push edi
push 02BDh
mov ecx, esi
call near ptr _ZNK24CTaskComplexKillCriminal13CreateSubTaskEiP4CPedb
mov edi, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 4
loc_68e82e:
sub eax, 03E8h
je short loc_68e887
sub eax, 016h
jne near ptr loc_68e936
mov edx, dword ptr [esi + 010h]
mov al, byte ptr [edx + 07C0h]
test al, al
push 0
je short loc_68e86a
mov eax, dword ptr [esp + 030h]
push eax
push 02D4h
mov ecx, esi
call near ptr _ZNK24CTaskComplexKillCriminal13CreateSubTaskEiP4CPedb
mov edi, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 4
loc_68e86a:
mov ecx, dword ptr [esp + 030h]
push ecx
push 02C5h
mov ecx, esi
call near ptr _ZNK24CTaskComplexKillCriminal13CreateSubTaskEiP4CPedb
mov edi, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 4
loc_68e887:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
mov edi, dword ptr [esp + 02Ch]
je short loc_68e8a9
fld dword ptr [ecx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_68e8a9
mov eax, ecx
jmp short loc_68e8b3
loc_68e8a9:
push 1
push edi
mov ecx, esi
call near ptr sub_68c3c0
loc_68e8b3:
test eax, eax
je short loc_68e8c7
push eax
mov ecx, esi
call near ptr sub_68c6e0
test al, al
jne near ptr loc_68e69f
loc_68e8c7:
mov al, byte ptr [esi + 01Ah]
test al, al
jne short loc_68e921
mov eax, dword ptr [edi + 058Ch]
test eax, eax
je short loc_68e921
mov ecx, dword ptr [esi + 010h]
mov al, byte ptr [ecx + 07C0h]
test al, al
jne short loc_68e917
test ebx, ebx
je short loc_68e906
fld dword ptr [ebx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp short loc_68e906
push 0
push edi
push 02BCh
jmp short loc_68e929
loc_68e906:
mov byte ptr [ecx + 07C0h], 1
mov ecx, dword ptr [esi + 010h]
push 0
call near ptr _ZN7CCopPed10SetPartnerEPS_
loc_68e917:
push 0
push edi
push 02BDh
jmp short loc_68e929
loc_68e921:
push 0
push edi
push 0516h
loc_68e929:
mov ecx, esi
call near ptr _ZNK24CTaskComplexKillCriminal13CreateSubTaskEiP4CPedb
mov byte ptr [esi + 019h], 1
mov edi, eax
loc_68e936:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
