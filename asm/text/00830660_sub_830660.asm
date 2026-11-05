.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Str2:byte
extern _atol:near
extern _strcmp:near
extern aOcp:byte
extern sub_82aad4:near
extern unk_8e31bc:byte
extern unk_c9af0c:byte
extern unk_c9af24:byte
public sub_830660
public loc_8306a9
public loc_8306b4
public loc_8306c7
public loc_8306ce
.text segment byte public use32 'CODE'
sub_830660:
push ebp
mov ebp, esp
sub esp, 0Ch
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push esi
mov esi, ecx
test esi, esi
mov dword ptr [ebp - 4], eax
je short loc_8306a9
cmp byte ptr [esi], 0
je short loc_8306a9
push offset Str2
push esi
call near ptr _strcmp
test eax, eax
pop ecx
pop ecx
je short loc_8306a9
push offset aOcp
push esi
call near ptr _strcmp
test eax, eax
pop ecx
pop ecx
jne short loc_8306c7
push 8
lea eax, [ebp - 0Ch]
push eax
push 0Bh
jmp short loc_8306b4
loc_8306a9:
push 8
lea eax, [ebp - 0Ch]
push eax
push 01004h
loc_8306b4:
push dword ptr ds:[unk_c9af0c]
call dword ptr ds:[unk_c9af24]
test eax, eax
je short loc_8306ce
lea esi, [ebp - 0Ch]
loc_8306c7:
push esi
call near ptr _atol
pop ecx
loc_8306ce:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop esi
call near ptr sub_82aad4
leave
ret
.text ends
end
