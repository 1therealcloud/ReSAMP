.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErro_9:byte
extern sub_79227b:near
public sub_792362
public loc_79237f
public loc_792397
public loc_7923a6
public loc_7923ca
.text segment byte public use32 'CODE'
sub_792362:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jne short loc_79237f
push offset aInternalErro_9
push eax
push eax
push ecx
call near ptr sub_79227b
add esp, 010h
mov eax, 080004005h
ret
loc_79237f:
cmp dword ptr [eax + 010h], 4
jne short loc_7923ca
mov edx, dword ptr [eax + 01Ch]
test edx, edx
je short loc_7923ca
cmp dword ptr [edx + 010h], 4
je short loc_7923ca
add eax, 018h
jmp short loc_7923a6
loc_792397:
mov edx, dword ptr [edx + 8]
mov dword ptr [edx + 02Ch], 1
mov eax, dword ptr [eax]
add eax, 0Ch
loc_7923a6:
mov edx, dword ptr [eax]
test edx, edx
jne short loc_792397
mov edx, dword ptr [ecx + 0Ch]
mov edx, dword ptr [edx + 01Ch]
mov edx, dword ptr [edx + 018h]
mov dword ptr [eax], edx
mov eax, dword ptr [ecx + 0Ch]
mov edx, dword ptr [eax + 01Ch]
mov eax, dword ptr [eax + 018h]
mov dword ptr [edx + 018h], eax
mov eax, dword ptr [ecx + 0Ch]
and dword ptr [eax + 018h], 0
loc_7923ca:
mov eax, dword ptr [ecx + 0Ch]
mov edx, dword ptr [eax + 01Ch]
mov dword ptr [ecx + 0Ch], edx
and dword ptr [eax + 01Ch], 0
mov edx, dword ptr [eax]
push 1
mov ecx, eax
call dword ptr [edx]
xor eax, eax
ret
.text ends
end
