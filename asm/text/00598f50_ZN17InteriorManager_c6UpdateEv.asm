.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10Interior_c4InitEP5RwV3d:near
extern _ZN15InteriorGroup_c11AddInteriorEP10Interior_c:near
extern _ZN15InteriorGroup_c4ExitEv:near
extern _ZN15InteriorGroup_c6UpdateEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6List_c10RemoveHeadEv:near
extern _ZN6List_c10RemoveItemEP10ListItem_c:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern __ftol2:near
extern sub_5947e0:near
extern sub_595320:near
extern sub_598a60:near
extern sub_598d80:near
public _ZN17InteriorManager_c6UpdateEv
public loc_598f71
public loc_598fd6
public loc_599000
public loc_599011
public loc_59902a
public loc_599032
public loc_59904f
public loc_599057
public loc_599071
public loc_599090
public loc_5990a3
public loc_5990b2
public loc_599101
public loc_599126
public loc_59912d
public loc_599139
public loc_59913c
public loc_599148
public loc_59914b
public loc_59919b
public loc_5991b0
public loc_5991c6
public loc_5991e7
public loc_5991f4
public loc_599202
.text segment byte public use32 'CODE'
_ZN17InteriorManager_c6UpdateEv:
sub esp, 0A24h
push esi
mov esi, ecx
mov al, byte ptr [esi + 04750h]
test al, al
mov dword ptr [esp + 020h], esi
je short loc_598f71
xor al, al
pop esi
add esp, 0A24h
ret
loc_598f71:
push ebx
push ebp
push edi
push -1
xor ebp, ebp
mov byte ptr [esp + 017h], 0
call near ptr _Z13FindPlayerPedi
mov edi, eax
mov al, byte ptr [edi + 02Fh]
add esp, 4
test al, al
je short loc_598fd6
mov al, byte ptr [esi + 04751h]
test al, al
je short loc_598fd6
mov eax, dword ptr [edi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je short loc_598fd6
mov edi, dword ptr [edi + 047Ch]
lea ecx, [edi + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 02C5h
je short loc_598fd6
push 020h
lea eax, [esp + 038h]
push eax
mov ecx, esi
call near ptr sub_598d80
mov ebp, eax
loc_598fd6:
push 041A00000h
push 8
push ebp
lea ecx, [esp + 040h]
push ecx
mov ecx, esi
call near ptr sub_598a60
mov edi, dword ptr [esi + 0428Ch]
test edi, edi
lea eax, [esi + 0428Ch]
mov dword ptr [esp + 014h], eax
je short loc_599057
mov edi, edi
loc_599000:
mov edx, dword ptr [edi + 4]
xor ecx, ecx
test ebp, ebp
mov dword ptr [esp + 018h], edx
jle short loc_599032
lea eax, [esp + 03Ch]
loc_599011:
mov edx, dword ptr [edi + 8]
cmp edx, dword ptr [eax - 8]
jne short loc_59902a
mov edx, dword ptr [eax]
mov bl, byte ptr [edi + 0Dh]
cmp bl, byte ptr [edx + 011h]
jne short loc_59902a
mov dl, byte ptr [eax + 044h]
test dl, dl
je short loc_59904f
loc_59902a:
inc ecx
add eax, 050h
cmp ecx, ebp
jl short loc_599011
loc_599032:
mov ecx, edi
call near ptr _ZN15InteriorGroup_c4ExitEv
mov ecx, dword ptr [esp + 014h]
push edi
call near ptr _ZN6List_c10RemoveItemEP10ListItem_c
push edi
lea ecx, [esi + 04298h]
call near ptr _ZN6List_c7AddItemEP10ListItem_c
loc_59904f:
mov edi, dword ptr [esp + 018h]
test edi, edi
jne short loc_599000
loc_599057:
test ebp, ebp
jle near ptr loc_5991e7
xor edi, edi
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 018h], ebp
loc_599071:
mov al, byte ptr [esp + edi*1 + 080h]
test al, al
jne near ptr loc_5991c6
mov eax, dword ptr [esp + 014h]
mov eax, dword ptr [eax]
xor cl, cl
test eax, eax
je short loc_5990b2
mov ebp, dword ptr [esp + edi*1 + 034h]
loc_599090:
cmp dword ptr [eax + 8], ebp
jne short loc_5990a3
mov edx, dword ptr [esp + edi*1 + 03Ch]
mov bl, byte ptr [eax + 0Dh]
cmp bl, byte ptr [edx + 011h]
jne short loc_5990a3
mov cl, 1
loc_5990a3:
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_599090
test cl, cl
jne near ptr loc_5991c6
loc_5990b2:
lea ecx, [esi + 04298h]
call near ptr _ZN6List_c10RemoveHeadEv
mov ebp, dword ptr [esp + edi*1 + 034h]
mov ebx, eax
mov eax, dword ptr [esp + edi*1 + 03Ch]
movsx ecx, byte ptr [eax + 011h]
push ecx
push ebp
mov ecx, ebx
call near ptr sub_5947e0
mov edx, dword ptr [esi + 0473Ch]
mov ecx, dword ptr [esp + 014h]
push ebx
mov dword ptr [ebx + 030h], edx
call near ptr _ZN6List_c7AddItemEP10ListItem_c
mov eax, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + eax*1 + 038h]
xor edi, edi
test eax, eax
mov dword ptr [esp + 028h], edi
mov dword ptr [esp + 030h], eax
jle near ptr loc_5991b0
loc_599101:
lea ecx, [esi + 03CA0h]
call near ptr _ZN6List_c10RemoveHeadEv
mov esi, eax
test esi, esi
je near ptr loc_59919b
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_599126
add eax, 030h
mov dword ptr [esp + 024h], eax
jmp short loc_59912d
loc_599126:
lea ecx, [ebp + 4]
mov dword ptr [esp + 024h], ecx
loc_59912d:
mov ecx, dword ptr [ebp + 014h]
test ecx, ecx
je short loc_599139
add ecx, 030h
jmp short loc_59913c
loc_599139:
lea ecx, [ebp + 4]
loc_59913c:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_599148
add eax, 030h
jmp short loc_59914b
loc_599148:
lea eax, [ebp + 4]
loc_59914b:
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 024h]
fmul dword ptr [ecx + 4]
mov edx, dword ptr [esp + 020h]
add edi, edx
shl edi, 2
fmul dword ptr [eax]
call near ptr __ftol2
mov edx, dword ptr [esp + edi*1 + 05Ch]
mov edi, dword ptr [esp + edi*1 + 03Ch]
add eax, edx
lea ecx, [edi + 010h]
mov dword ptr [esi + 014h], ecx
mov dword ptr [esi + 8], eax
movzx edx, byte ptr [ebp + 02Fh]
push edi
mov ecx, esi
mov dword ptr [esi + 010h], edx
mov dword ptr [esi + 0Ch], ebx
call near ptr _ZN10Interior_c4InitEP5RwV3d
push esi
mov ecx, ebx
call near ptr _ZN15InteriorGroup_c11AddInteriorEP10Interior_c
mov edi, dword ptr [esp + 028h]
mov byte ptr [esp + 013h], 1
loc_59919b:
mov eax, dword ptr [esp + 030h]
mov esi, dword ptr [esp + 02Ch]
inc edi
cmp edi, eax
mov dword ptr [esp + 028h], edi
jl near ptr loc_599101
loc_5991b0:
mov ecx, ebx
call near ptr sub_595320
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edi, dword ptr [esp + 01Ch]
mov dword ptr [esi + 04754h], eax
loc_5991c6:
mov ecx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 018h]
add edi, 050h
add ecx, 014h
dec eax
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 018h], eax
jne near ptr loc_599071
loc_5991e7:
mov ecx, dword ptr [esp + 014h]
mov esi, dword ptr [ecx]
test esi, esi
pop edi
pop ebp
pop ebx
je short loc_599202
loc_5991f4:
mov ecx, esi
call near ptr _ZN15InteriorGroup_c6UpdateEv
mov esi, dword ptr [esi + 4]
test esi, esi
jne short loc_5991f4
loc_599202:
mov al, byte ptr [esp + 7]
pop esi
add esp, 0A24h
ret
db 090h,090h
.text ends
end
