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
extern unk_858b3c:byte
public _ZN11CAutomobile14SetTotalDamageEb
public loc_6a2800
public loc_6a285b
public loc_6a2898
public loc_6a28a7
public loc_6a28b3
public loc_6a2920
public loc_6a295d
public loc_6a296c
.text segment byte public use32 'CODE'
_ZN11CAutomobile14SetTotalDamageEb:
push ecx
push ebx
push ebp
push esi
push edi
mov esi, ecx
xor edi, edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6a2800:
push edi
call near ptr sub_6c26f0
mov ebp, eax
mov eax, dword ptr [esi + ebp*4 + 0648h]
add esp, 4
test eax, eax
je near ptr loc_6a28a7
mov al, byte ptr [esp + 018h]
test al, al
je short loc_6a285b
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858b3c]
call near ptr __ftol2
test eax, eax
jne short loc_6a285b
push 4
push edi
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 0
jmp short loc_6a2898
loc_6a285b:
lea ebx, [esi + 05A0h]
push edi
mov ecx, ebx
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
test eax, eax
jne short loc_6a28a7
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 05Ch]
mov ecx, ebp
mov edx, 1
shl edx, cl
test dword ptr [eax + 0310h], edx
je short loc_6a28a7
push 2
push edi
mov ecx, ebx
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 2
loc_6a2898:
mov eax, dword ptr [esi + ebp*4 + 0648h]
mov ecx, esi
push eax
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
loc_6a28a7:
inc edi
cmp edi, 6
jl near ptr loc_6a2800
xor edi, edi
loc_6a28b3:
cmp edi, 2
je near ptr loc_6a296c
cmp edi, 3
je near ptr loc_6a296c
push edi
call near ptr _ZN14CDamageManager24GetCarNodeIndexFromPanelE7ePanels
mov ebp, eax
mov eax, dword ptr [esi + ebp*4 + 0648h]
add esp, 4
test eax, eax
je near ptr loc_6a296c
mov al, byte ptr [esp + 018h]
test al, al
je short loc_6a2920
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858b3c]
call near ptr __ftol2
test eax, eax
jne short loc_6a2920
push 3
push edi
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager14SetPanelStatusEij
push 0
jmp short loc_6a295d
loc_6a2920:
lea ebx, [esi + 05A0h]
push edi
mov ecx, ebx
call near ptr _ZNK14CDamageManager14GetPanelStatusEi
test eax, eax
jne short loc_6a296c
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 05Ch]
mov ecx, ebp
mov eax, 1
shl eax, cl
test dword ptr [edx + 0310h], eax
je short loc_6a296c
push 1
push edi
mov ecx, ebx
call near ptr _ZN14CDamageManager14SetPanelStatusEij
push 2
loc_6a295d:
mov ecx, dword ptr [esi + ebp*4 + 0648h]
push ecx
mov ecx, esi
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
loc_6a296c:
inc edi
cmp edi, 7
jl near ptr loc_6a28b3
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 4
db 090h,090h
.text ends
end
