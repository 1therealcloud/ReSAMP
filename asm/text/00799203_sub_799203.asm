.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern aArrayDimension:byte
extern sub_782751:near
extern sub_7921dc:near
extern sub_798e60:near
public sub_799203
public loc_799230
public loc_79924b
public loc_79924d
public loc_799251
public loc_799255
public loc_79925d
public loc_79926c
public loc_799276
.text segment byte public use32 'CODE'
sub_799203:
push ebp
mov ebp, esp
push esi
lea eax, [ebp + 0Ch]
push eax
push dword ptr [ebp + 0Ch]
mov esi, ecx
call near ptr sub_798e60
test eax, eax
jge short loc_799230
push offset aArrayDimension
push 0BF2h
push 0
push esi
call near ptr sub_7921dc
add esp, 010h
jmp short loc_799251
loc_799230:
push 018h
call near ptr _Znwj
xor esi, esi
cmp eax, esi
pop ecx
je short loc_79924b
push dword ptr [ebp + 0Ch]
mov ecx, eax
push esi
call near ptr sub_782751
jmp short loc_79924d
loc_79924b:
xor eax, eax
loc_79924d:
cmp eax, esi
jne short loc_799255
loc_799251:
xor eax, eax
jmp short loc_799276
loc_799255:
cmp dword ptr [ebp + 8], esi
lea ecx, [ebp + 8]
je short loc_79926c
loc_79925d:
mov edx, dword ptr [ecx]
cmp dword ptr [edx + 4], 7
jne short loc_79926c
lea ecx, [edx + 010h]
cmp dword ptr [ecx], esi
jne short loc_79925d
loc_79926c:
mov edx, dword ptr [ecx]
mov dword ptr [eax + 010h], edx
mov dword ptr [ecx], eax
mov eax, dword ptr [ebp + 8]
loc_799276:
pop esi
pop ebp
ret 8
.text ends
end
