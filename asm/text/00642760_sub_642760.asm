.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern __ftol2:near
extern _rand:near
extern fOne:byte
extern unk_858b14:byte
extern unk_858c4c:byte
extern unk_859044:byte
extern unk_86ebc4:byte
public sub_642760
public loc_6427bc
public loc_6427c1
public loc_6427ef
public loc_6427fc
public loc_642873
public loc_642877
public loc_642880
public loc_642884
public loc_6428af
.text segment byte public use32 'CODE'
sub_642760:
push ecx
push ebx
mov ebx, ecx
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [ecx + 058Ch]
mov eax, dword ptr [eax + 0460h]
push ebp
push esi
or esi, 0FFFFFFFFh
test eax, eax
push edi
je near ptr loc_642877
cmp eax, ecx
je near ptr loc_642877
mov eax, dword ptr [eax + 047Ch]
push 02C5h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je near ptr loc_642873
mov esi, dword ptr [eax + 020h]
cmp esi, -1
mov ebp, dword ptr [eax + 028h]
mov dword ptr [esp + 010h], ebp
jne near ptr loc_642884
mov ecx, dword ptr [esp + 018h]
loc_6427bc:
mov edi, 0464h
loc_6427c1:
mov edx, dword ptr [ecx + 058Ch]
mov eax, dword ptr [edi + edx*1]
test eax, eax
je short loc_6427fc
cmp eax, ecx
je short loc_6427fc
mov eax, dword ptr [eax + 047Ch]
push 02C5h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_6427ef
mov ebp, dword ptr [eax + 028h]
mov esi, dword ptr [eax + 020h]
loc_6427ef:
cmp esi, -1
jne near ptr loc_642880
mov ecx, dword ptr [esp + 018h]
loc_6427fc:
add edi, 4
cmp edi, 0470h
jl short loc_6427c1
cmp esi, -1
mov dword ptr [esp + 010h], ebp
jne short loc_642884
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ebx + 020h], eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_86ebc4]
call near ptr __ftol2
mov ecx, 03Ch
sub ecx, eax
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_859044]
fdivr dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
pop edi
pop esi
pop ebp
mov dword ptr [ebx + 028h], eax
mov dword ptr [ebx + 02Ch], 0
pop ebx
pop ecx
ret 4
loc_642873:
mov ecx, dword ptr [esp + 018h]
loc_642877:
mov ebp, dword ptr [esp + 010h]
jmp near ptr loc_6427bc
loc_642880:
mov dword ptr [esp + 010h], ebp
loc_642884:
mov dword ptr [ebx + 020h], esi
mov dword ptr [ebx + 028h], ebp
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, esi
cdq
idiv ebp
and eax, 080000001h
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
fidiv dword ptr [esp + 010h]
fstp dword ptr [ebx + 02Ch]
jns short loc_6428af
dec eax
or eax, 0FFFFFFFEh
inc eax
loc_6428af:
pop edi
pop esi
pop ebp
mov dword ptr [ebx + 030h], eax
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
