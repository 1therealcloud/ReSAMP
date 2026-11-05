.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_79280e:near
public sub_7931f4
public loc_793212
public loc_793223
public loc_793230
public loc_793233
.text segment byte public use32 'CODE'
sub_7931f4:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je short loc_793233
cmp dword ptr [esi + 4], 0Ch
jne short loc_793233
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_793212
and dword ptr [esi + 014h], eax
and dword ptr [esi + 018h], eax
jmp short loc_793233
loc_793212:
cmp dword ptr [eax + 4], 8
jne short loc_793223
mov ecx, dword ptr [eax + 018h]
mov dword ptr [esi + 014h], ecx
mov eax, dword ptr [eax + 01Ch]
jmp short loc_793230
loc_793223:
push eax
mov dword ptr [esi + 014h], 1
call near ptr sub_79280e
loc_793230:
mov dword ptr [esi + 018h], eax
loc_793233:
pop esi
ret 4
.text ends
end
