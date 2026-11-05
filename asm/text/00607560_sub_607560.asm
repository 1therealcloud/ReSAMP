.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic17LaRiotsActiveHereEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CPedType10GetPedFlagEi:near
extern _ZNK13CAcquaintance16GetAcquaintancesEi:near
extern fZero:byte
extern sub_603af0:near
extern sub_605550:near
extern sub_606ba0:near
extern unk_859ef8:byte
extern unk_8d235c:byte
extern unk_8d2360:byte
public sub_607560
public loc_607585
public loc_6075a2
public loc_6075b0
public loc_6075fd
public loc_607601
public loc_607628
public loc_60766a
public loc_60766f
public loc_607683
public loc_60768a
public loc_607694
public loc_60769d
.text segment byte public use32 'CODE'
sub_607560:
mov eax, dword ptr [esp + 4]
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
push esi
push edi
push 0
mov ebp, ecx
mov ecx, dword ptr [eax + 047Ch]
push ebx
call near ptr sub_605550
fstp dword ptr [esp + 020h]
mov esi, 4
loc_607585:
cmp esi, dword ptr [esp + 01Ch]
je near ptr loc_60768a
mov ecx, dword ptr [esp + 018h]
cmp ecx, -1
je short loc_6075a2
cmp ecx, esi
jne near ptr loc_607683
jmp short loc_6075b0
loc_6075a2:
cmp esi, 2
jne short loc_6075b0
cmp dword ptr [ebx + 0598h], 6
je short loc_607601
loc_6075b0:
mov ecx, dword ptr [esp + 014h]
push esi
add ecx, 04E0h
call near ptr _ZNK13CAcquaintance16GetAcquaintancesEi
mov edi, eax
mov eax, dword ptr [ebx + 0598h]
push eax
call near ptr _ZN8CPedType10GetPedFlagEi
add esp, 4
db 085h,0C7h ; test edi, eax
setne al
test al, al
jne short loc_6075fd
call near ptr _ZN10CGameLogic17LaRiotsActiveHereEv
test al, al
je near ptr loc_607683
mov ecx, dword ptr [esp + 014h]
push ebx
push ecx
call near ptr sub_603af0
add esp, 8
test al, al
je near ptr loc_607683
loc_6075fd:
mov ecx, dword ptr [esp + 018h]
loc_607601:
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_607628
cmp esi, 4
jne short loc_607683
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_607683
loc_607628:
cmp ecx, -1
mov eax, dword ptr [esp + 024h]
mov edi, dword ptr [esp + 028h]
mov dword ptr [eax], ebx
mov dword ptr [edi], esi
jne short loc_607694
mov eax, dword ptr [eax]
test eax, eax
je short loc_607683
mov edx, dword ptr [esp + 014h]
push eax
push esi
push edx
mov ecx, ebp
call near ptr sub_606ba0
mov cl, al
cmp dword ptr [edi], 4
jne short loc_60766a
fld dword ptr [esp + 020h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
mov eax, dword ptr ds:[unk_8d2360]
jnp short loc_60766f
loc_60766a:
mov eax, dword ptr ds:[unk_8d235c]
loc_60766f:
test cl, cl
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ebp], edx
mov dword ptr [ebp + 4], eax
mov byte ptr [ebp + 8], 1
jne short loc_60769d
loc_607683:
dec esi
jns near ptr loc_607585
loc_60768a:
pop edi
pop esi
pop ebp
or eax, 0FFFFFFFFh
pop ebx
ret 018h
loc_607694:
pop edi
pop esi
pop ebp
mov eax, ecx
pop ebx
ret 018h
loc_60769d:
mov eax, dword ptr [edi]
pop edi
pop esi
pop ebp
pop ebx
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
