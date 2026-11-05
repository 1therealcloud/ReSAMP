.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZNK11CEventGroup14GetEventOfTypeEi:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern _ZNK16CPedIntelligence15GetTaskFightingEv:near
public sub_43aba0
public loc_43abe5
public loc_43abe7
public loc_43abee
public loc_43ac34
public loc_43ac3a
.text segment byte public use32 'CODE'
sub_43aba0:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne near ptr loc_43ac3a
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence15GetTaskFightingEv
test eax, eax
jne near ptr loc_43ac3a
mov al, byte ptr [esp + 8]
test al, al
je short loc_43abee
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
add esp, 4
test eax, eax
je short loc_43abe5
mov eax, dword ptr [eax]
jmp short loc_43abe7
loc_43abe5:
xor eax, eax
loc_43abe7:
mov ecx, dword ptr [eax + 02Ch]
test ecx, ecx
jne short loc_43ac3a
loc_43abee:
mov eax, dword ptr [esi + 0534h]
cmp eax, 5
je short loc_43ac3a
cmp eax, 6
je short loc_43ac3a
cmp eax, 7
je short loc_43ac3a
cmp byte ptr [esi + 0484h], 2
je short loc_43ac34
mov ecx, dword ptr [esi + 047Ch]
push 04B4h
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
jne short loc_43ac3a
mov esi, dword ptr [esi + 047Ch]
push 013h
lea ecx, [esi + 068h]
call near ptr _ZNK11CEventGroup14GetEventOfTypeEi
test eax, eax
jne short loc_43ac3a
loc_43ac34:
mov al, 1
pop esi
ret 4
loc_43ac3a:
xor al, al
pop esi
ret 4
.text ends
end
