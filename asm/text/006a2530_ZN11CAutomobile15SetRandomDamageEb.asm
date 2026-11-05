.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14CDamageManager13SetDoorStatusE6eDoorsj:near
extern _ZN14CDamageManager14SetPanelStatusEij:near
extern _ZN14CDamageManager24GetCarNodeIndexFromPanelE7ePanels:near
extern _ZN8CVehicle22SetComponentVisibilityEP7RwFramej:near
extern _ZNK14CDamageManager13GetDoorStatusE6eDoors:near
extern _ZNK14CDamageManager14GetPanelStatusEi:near
extern __ftol2:near
extern _rand:near
extern sub_6c26f0:near
extern unk_858b14:byte
extern unk_858b44:byte
extern unk_858b90:byte
extern unk_859024:byte
public _ZN11CAutomobile15SetRandomDamageEb
public loc_6a2548
public loc_6a255e
public loc_6a2563
public loc_6a25cc
public loc_6a25ec
public loc_6a261b
public loc_6a2633
public loc_6a263c
public loc_6a2650
public loc_6a2684
public loc_6a2690
public loc_6a269f
public loc_6a26a3
public loc_6a26fa
public loc_6a2710
public loc_6a2730
public loc_6a2760
public loc_6a276f
public loc_6a2773
public loc_6a27c8
public loc_6a27e5
.text segment byte public use32 'CODE'
_ZN11CAutomobile15SetRandomDamageEb:
sub esp, 01Ch
push ebx
push ebp
xor eax, eax
push esi
mov ebx, ecx
mov dword ptr [esp + 018h], eax
push edi
mov dword ptr [esp + 010h], ebx
mov word ptr [esp + 020h], ax
loc_6a2548:
cmp eax, 2
je short loc_6a255e
cmp eax, 3
je short loc_6a255e
cmp eax, 4
je short loc_6a255e
mov byte ptr [esp + eax*1 + 024h], 0
jmp short loc_6a2563
loc_6a255e:
mov byte ptr [esp + eax*1 + 024h], 1
loc_6a2563:
inc eax
cmp eax, 7
jl short loc_6a2548
mov al, byte ptr [esp + 030h]
test al, al
je short loc_6a25ec
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858b44]
call near ptr __ftol2
test eax, eax
mov dword ptr [esp + 014h], eax
jne short loc_6a25cc
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859024]
call near ptr __ftol2
mov ecx, 1
sub ecx, eax
mov dword ptr [esp + 030h], ecx
jmp short loc_6a263c
loc_6a25cc:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858b90]
jmp short loc_6a2633
loc_6a25ec:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b14]
call near ptr __ftol2
test eax, eax
mov dword ptr [esp + 014h], eax
jne short loc_6a261b
mov dword ptr [esp + 030h], 1
jmp short loc_6a263c
loc_6a261b:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b14]
loc_6a2633:
call near ptr __ftol2
mov dword ptr [esp + 030h], eax
loc_6a263c:
mov eax, dword ptr [esp + 014h]
xor ebp, ebp
test eax, eax
jle near ptr loc_6a2710
add ebx, 05A0h
loc_6a2650:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
mov ecx, 6
sub ecx, ebp
mov dword ptr [esp + 018h], ecx
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 018h]
call near ptr __ftol2
test ebp, ebp
jne short loc_6a2684
mov esi, eax
jmp short loc_6a26a3
loc_6a2684:
or ecx, 0FFFFFFFFh
or esi, 0FFFFFFFFh
cmp eax, -1
jle short loc_6a26a3
nop
loc_6a2690:
cmp esi, 6
jge short loc_6a26a3
mov dl, byte ptr [esp + esi*1 + 01Dh]
inc esi
test dl, dl
jne short loc_6a269f
inc ecx
loc_6a269f:
cmp ecx, eax
jl short loc_6a2690
loc_6a26a3:
push esi
call near ptr sub_6c26f0
add esp, 4
push esi
mov ecx, ebx
mov edi, eax
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
test eax, eax
jne short loc_6a26fa
mov edx, dword ptr [esp + 010h]
movsx eax, word ptr [edx + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 05Ch]
mov ecx, edi
mov eax, 1
shl eax, cl
test dword ptr [edx + 0310h], eax
je short loc_6a26fa
push 2
push esi
mov ecx, ebx
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [ecx + edi*4 + 0648h]
push 2
push edx
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
loc_6a26fa:
mov eax, dword ptr [esp + 014h]
inc ebp
cmp ebp, eax
mov byte ptr [esp + esi*1 + 01Ch], 1
jl near ptr loc_6a2650
mov ebx, dword ptr [esp + 010h]
loc_6a2710:
mov eax, dword ptr [esp + 030h]
test eax, eax
jle near ptr loc_6a27e5
lea ebp, [ebx + 05A0h]
mov dword ptr [esp + 030h], 4
mov dword ptr [esp + 014h], eax
mov edi, edi
loc_6a2730:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 030h]
call near ptr __ftol2
or ecx, 0FFFFFFFFh
or esi, 0FFFFFFFFh
cmp eax, -1
jle short loc_6a2773
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6a2760:
cmp esi, 7
jge short loc_6a2773
mov dl, byte ptr [esp + esi*1 + 025h]
inc esi
test dl, dl
jne short loc_6a276f
inc ecx
loc_6a276f:
cmp ecx, eax
jl short loc_6a2760
loc_6a2773:
push esi
call near ptr _ZN14CDamageManager24GetCarNodeIndexFromPanelE7ePanels
add esp, 4
push esi
mov ecx, ebp
mov edi, eax
call near ptr _ZNK14CDamageManager14GetPanelStatusEi
test eax, eax
jne short loc_6a27c8
mov ebx, dword ptr [esp + 010h]
movsx eax, word ptr [ebx + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 05Ch]
mov ecx, edi
mov eax, 1
shl eax, cl
test dword ptr [edx + 0310h], eax
je short loc_6a27c8
push 1
push esi
mov ecx, ebp
call near ptr _ZN14CDamageManager14SetPanelStatusEij
mov ecx, dword ptr [ebx + edi*4 + 0648h]
push 2
push ecx
mov ecx, ebx
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
loc_6a27c8:
mov ecx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 014h]
dec ecx
dec eax
mov byte ptr [esp + esi*1 + 024h], 1
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 014h], eax
jne near ptr loc_6a2730
loc_6a27e5:
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret 4
db 090h
.text ends
end
