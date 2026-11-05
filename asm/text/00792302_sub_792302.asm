.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern aInternalErrorO:byte
extern sub_782357:near
extern sub_79227b:near
public sub_792302
public loc_79231a
public loc_79233c
public loc_79233e
public loc_792359
public loc_79235e
.text segment byte public use32 'CODE'
sub_792302:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_79231a
cmp dword ptr [esp + 0Ch], 0
jne short loc_79231a
mov eax, dword ptr [eax + 014h]
mov dword ptr [esp + 0Ch], eax
loc_79231a:
push 020h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_79233c
push dword ptr [esi + 0Ch]
mov ecx, eax
push 0
push dword ptr [esp + 014h]
push dword ptr [esp + 014h]
call near ptr sub_782357
jmp short loc_79233e
loc_79233c:
xor eax, eax
loc_79233e:
test eax, eax
jne short loc_792359
push offset aInternalErrorO
push eax
push eax
push esi
call near ptr sub_79227b
add esp, 010h
mov eax, 08007000Eh
jmp short loc_79235e
loc_792359:
mov dword ptr [esi + 0Ch], eax
xor eax, eax
loc_79235e:
pop esi
ret 8
.text ends
end
