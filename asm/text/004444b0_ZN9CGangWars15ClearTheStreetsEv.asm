.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK4CPed8IsPlayerEv:near
public _ZN9CGangWars15ClearTheStreetsEv
public loc_4444cc
public loc_444500
public loc_44451e
public loc_444524
.text segment byte public use32 'CODE'
_ZN9CGangWars15ClearTheStreetsEv:
push ebp
mov ebp, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push edi
mov edi, dword ptr [ebp + 8]
test edi, edi
je short loc_444524
push ebx
mov ebx, edi
push esi
imul ebx, ebx, 07C4h
lea esp, [esp]
loc_4444cc:
mov eax, dword ptr [ebp + 4]
mov cl, byte ptr [eax + edi*1 - 1]
dec edi
sub ebx, 07C4h
test cl, cl
js short loc_44451e
mov esi, dword ptr [ebp]
add esi, ebx
je short loc_44451e
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_44451e
mov eax, dword ptr [esi + 0598h]
cmp eax, 4
je short loc_444500
cmp eax, 5
jne short loc_44451e
loc_444500:
mov esi, dword ptr [esi + 047Ch]
push 0390h
lea ecx, [esi + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_44451e
mov dword ptr [eax + 0Ch], 7
loc_44451e:
test edi, edi
jne short loc_4444cc
pop esi
pop ebx
loc_444524:
pop edi
pop ebp
ret
sub bh, ah
dec dword ptr [esi]
nop
nop
nop
nop
nop
.text ends
end
