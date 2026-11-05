.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aEmptyDistanceT:byte
extern aIncompleteDist:byte
extern aIncompleteLite:byte
extern aOversubscrib_0:byte
extern aOversubscrib_1:byte
extern sub_7eaab0:near
extern unk_8841e0:byte
extern unk_884260:byte
extern unk_8842e0:byte
extern unk_884358:byte
public sub_7eaf60
public loc_7eaf93
public loc_7eb02c
public loc_7eb03f
public loc_7eb05e
public loc_7eb082
public loc_7eb087
public loc_7eb093
public loc_7eb0a6
public loc_7eb0c5
public loc_7eb0ca
public loc_7eb0d6
.text segment byte public use32 'CODE'
sub_7eaf60:
push ecx
push ebx
mov ebx, dword ptr [esp + 02Ch]
push ebp
push esi
mov eax, dword ptr [ebx + 028h]
push edi
push 4
push 0120h
push eax
mov dword ptr [esp + 01Ch], 0
call dword ptr [ebx + 020h]
mov edi, eax
add esp, 0Ch
test edi, edi
jne short loc_7eaf93
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFCh
pop ebx
pop ecx
ret
loc_7eaf93:
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 018h]
lea ecx, [esp + 010h]
push edi
push ecx
mov ecx, dword ptr [esp + 034h]
push edx
mov edx, dword ptr [esp + 02Ch]
push eax
push ecx
push offset unk_884260
push offset unk_8841e0
push 0101h
push ebp
push edx
call near ptr sub_7eaab0
mov esi, eax
add esp, 028h
test esi, esi
jne near ptr loc_7eb0a6
mov eax, dword ptr [esp + 024h]
cmp dword ptr [eax], 0
je near ptr loc_7eb0ca
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 028h]
lea ecx, [esp + 010h]
push edi
push ecx
mov ecx, dword ptr [esp + 038h]
push edx
mov edx, dword ptr [esp + 028h]
push eax
mov eax, dword ptr [esp + 030h]
push ecx
push offset unk_884358
push offset unk_8842e0
push esi
lea ecx, [eax + ebp*4]
push edx
push ecx
call near ptr sub_7eaab0
mov esi, eax
add esp, 028h
test esi, esi
jne short loc_7eb03f
mov edx, dword ptr [esp + 028h]
cmp dword ptr [edx], 0
jne short loc_7eb02c
cmp ebp, 0101h
ja short loc_7eb087
loc_7eb02c:
mov eax, dword ptr [ebx + 028h]
push edi
push eax
call dword ptr [ebx + 024h]
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_7eb03f:
cmp esi, -3
jne short loc_7eb05e
mov ecx, dword ptr [ebx + 028h]
push edi
push ecx
mov dword ptr [ebx + 018h], offset aOversubscrib_0
call dword ptr [ebx + 024h]
add esp, 8
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_7eb05e:
cmp esi, -5
jne short loc_7eb082
mov ecx, dword ptr [ebx + 028h]
push edi
push ecx
mov dword ptr [ebx + 018h], offset aIncompleteDist
mov esi, 0FFFFFFFDh
call dword ptr [ebx + 024h]
add esp, 8
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_7eb082:
cmp esi, -4
je short loc_7eb093
loc_7eb087:
mov dword ptr [ebx + 018h], offset aEmptyDistanceT
mov esi, 0FFFFFFFDh
loc_7eb093:
mov ecx, dword ptr [ebx + 028h]
push edi
push ecx
call dword ptr [ebx + 024h]
add esp, 8
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_7eb0a6:
cmp esi, -3
jne short loc_7eb0c5
mov edx, dword ptr [ebx + 028h]
push edi
push edx
mov dword ptr [ebx + 018h], offset aOversubscrib_1
call dword ptr [ebx + 024h]
add esp, 8
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_7eb0c5:
cmp esi, -4
je short loc_7eb0d6
loc_7eb0ca:
mov dword ptr [ebx + 018h], offset aIncompleteLite
mov esi, 0FFFFFFFDh
loc_7eb0d6:
mov edx, dword ptr [ebx + 028h]
push edi
push edx
call dword ptr [ebx + 024h]
add esp, 8
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
