.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AdjustPointer@@YAPAXPAXABUPMD@@@Z:near
extern ?TypeMatch@@YAHPBU_s_HandlerType@@PBU_s_CatchableType@@PBU_s_ThrowInfo@@@Z:near
extern ?_ValidateExecute@@YAHP6GHXZ@Z:near
extern ?_ValidateRead@@YAHPBXI@Z:near
extern ?_ValidateWrite@@YAHPAXI@Z:near
extern ?terminate@@YAXXZ:near
extern __SEH_epilog:near
extern __getptd:near
extern __try:near
extern _memmove:near
extern sub_821540:near
extern sub_821547:near
extern sub_827adf:near
extern unk_888340:byte
public ?BuildCatchObject@@YAXPAUEHExceptionRecord@@PAXPBU_s_HandlerType@@PBU_s_CatchableType@@@Z
public loc_82749b
public loc_8274a5
public loc_8274d8
public loc_8274e7
public loc_827532
public loc_82756b
public loc_8275af
public loc_8275c0
public loc_8275c5
public loc_8275c9
public loc_8275f2
public loc_827631
public loc_827638
public loc_827640
public loc_827663
public loc_827686
public loc_8276a9
public loc_8276d3
public loc_8276df
public loc_8276e2
public loc_8276e4
.text segment byte public use32 'CODE'
?BuildCatchObject@@YAXPAUEHExceptionRecord@@PAXPBU_s_HandlerType@@PBU_s_CatchableType@@@Z:
push 8
push offset unk_888340
call near ptr __try
mov esi, ecx
mov eax, dword ptr [ebp + 0Ch]
mov edi, edx
mov ebx, dword ptr [ebp + 8]
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je near ptr loc_8275c9
cmp byte ptr [ecx + 8], 0
je near ptr loc_8275c9
mov ecx, dword ptr [eax + 8]
test ecx, ecx
jne short loc_82749b
test byte ptr [eax + 3], 080h
je near ptr loc_8275c9
loc_82749b:
mov eax, dword ptr [eax]
test eax, eax
js short loc_8274a5
lea edi, [ecx + edi*1 + 0Ch]
loc_8274a5:
and dword ptr [ebp - 4], 0
push 1
push dword ptr [ebx + 018h]
test al, 8
je short loc_8274e7
call near ptr ?_ValidateRead@@YAHPBXI@Z
pop ecx
pop ecx
test eax, eax
je near ptr loc_8275c0
push 1
push edi
call near ptr ?_ValidateWrite@@YAHPAXI@Z
pop ecx
pop ecx
test eax, eax
je near ptr loc_8275c0
mov eax, dword ptr [ebx + 018h]
mov dword ptr [edi], eax
loc_8274d8:
lea ecx, [esi + 8]
call near ptr ?AdjustPointer@@YAPAXPAXABUPMD@@@Z
mov dword ptr [edi], eax
jmp near ptr loc_8275c5
loc_8274e7:
test byte ptr [esi], 1
je short loc_827532
call near ptr ?_ValidateRead@@YAHPBXI@Z
pop ecx
pop ecx
test eax, eax
je near ptr loc_8275c0
push 1
push edi
call near ptr ?_ValidateWrite@@YAHPAXI@Z
pop ecx
pop ecx
test eax, eax
je near ptr loc_8275c0
push dword ptr [esi + 014h]
push dword ptr [ebx + 018h]
push edi
call near ptr _memmove
add esp, 0Ch
cmp dword ptr [esi + 014h], 4
jne near ptr loc_8275c5
mov eax, dword ptr [edi]
test eax, eax
je near ptr loc_8275c5
jmp short loc_8274d8
loc_827532:
cmp dword ptr [esi + 018h], 0
jne short loc_82756b
call near ptr ?_ValidateRead@@YAHPBXI@Z
pop ecx
pop ecx
test eax, eax
je short loc_8275c0
push 1
push edi
call near ptr ?_ValidateWrite@@YAHPAXI@Z
pop ecx
pop ecx
test eax, eax
je short loc_8275c0
push dword ptr [esi + 014h]
lea ecx, [esi + 8]
mov eax, dword ptr [ebx + 018h]
call near ptr ?AdjustPointer@@YAPAXPAXABUPMD@@@Z
push eax
push edi
call near ptr _memmove
add esp, 0Ch
jmp short loc_8275c5
loc_82756b:
call near ptr ?_ValidateRead@@YAHPBXI@Z
pop ecx
pop ecx
test eax, eax
je short loc_8275c0
push 1
push edi
call near ptr ?_ValidateWrite@@YAHPAXI@Z
pop ecx
pop ecx
test eax, eax
je short loc_8275c0
push dword ptr [esi + 018h]
call near ptr ?_ValidateExecute@@YAHP6GHXZ@Z
pop ecx
test eax, eax
je short loc_8275c0
mov eax, dword ptr [ebx + 018h]
lea ecx, [esi + 8]
test byte ptr [esi], 4
je short loc_8275af
push 1
call near ptr ?AdjustPointer@@YAPAXPAXABUPMD@@@Z
push eax
push dword ptr [esi + 018h]
push edi
call near ptr sub_821547
jmp short loc_8275c5
loc_8275af:
call near ptr ?AdjustPointer@@YAPAXPAXABUPMD@@@Z
push eax
push dword ptr [esi + 018h]
push edi
call near ptr sub_821540
jmp short loc_8275c5
loc_8275c0:
call near ptr sub_827adf
loc_8275c5:
or dword ptr [ebp - 4], 0FFFFFFFFh
loc_8275c9:
call near ptr __SEH_epilog
ret
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
jmp near ptr ?terminate@@YAXXZ
push ebp
mov ebp, esp
sub esp, 014h
mov eax, dword ptr [ebp + 8]
push edi
xor edi, edi
cmp eax, edi
jne short loc_8275f2
xor eax, eax
jmp near ptr loc_8276e4
loc_8275f2:
push ebx
mov ebx, dword ptr [eax]
push esi
mov esi, dword ptr [ebp + 0Ch]
cmp esi, edi
je near ptr loc_8276a9
cmp byte ptr [esi + 8], 0
je near ptr loc_8276a9
cmp dword ptr [ebx], 0E06D7363h
jne short loc_827631
cmp dword ptr [ebx + 010h], 3
jne short loc_827631
cmp dword ptr [ebx + 014h], 019930520h
jne short loc_827631
cmp dword ptr [ebx + 01Ch], edi
jne short loc_827640
call near ptr __getptd
cmp dword ptr [eax + 078h], edi
jne short loc_827638
loc_827631:
xor eax, eax
jmp near ptr loc_8276e2
loc_827638:
call near ptr __getptd
mov ebx, dword ptr [eax + 078h]
loc_827640:
mov eax, dword ptr [ebp + 010h]
or eax, 080000000h
mov dword ptr [ebp - 014h], eax
mov eax, dword ptr [ebx + 01Ch]
mov eax, dword ptr [eax + 0Ch]
lea ecx, [eax + 4]
mov eax, dword ptr [eax]
cmp eax, edi
mov dword ptr [ebp - 010h], esi
mov dword ptr [ebp + 8], ecx
mov dword ptr [ebp - 4], eax
jle short loc_827631
loc_827663:
mov eax, dword ptr [ebp + 8]
push dword ptr [ebx + 01Ch]
mov edi, dword ptr [eax]
lea esi, [ebp - 014h]
call near ptr ?TypeMatch@@YAHPBU_s_HandlerType@@PBU_s_CatchableType@@PBU_s_ThrowInfo@@@Z
test eax, eax
pop ecx
jne short loc_827686
dec dword ptr [ebp - 4]
add dword ptr [ebp + 8], 4
cmp dword ptr [ebp - 4], eax
jg short loc_827663
jmp short loc_827631
loc_827686:
call near ptr __getptd
mov edx, dword ptr [ebp + 014h]
add eax, 080h
inc dword ptr [eax]
test edx, edx
je short loc_8276df
lea eax, [ebp - 014h]
push eax
push ebx
mov ecx, edi
call near ptr ?BuildCatchObject@@YAXPAUEHExceptionRecord@@PAXPBU_s_HandlerType@@PBU_s_CatchableType@@@Z
pop ecx
pop ecx
jmp short loc_8276df
loc_8276a9:
cmp dword ptr [ebx], 0E06D7363h
jne short loc_8276d3
cmp dword ptr [ebx + 010h], 3
jne short loc_8276d3
cmp dword ptr [ebx + 014h], 019930520h
jne short loc_8276d3
cmp dword ptr [ebx + 01Ch], edi
jne short loc_8276d3
call near ptr __getptd
cmp dword ptr [eax + 078h], edi
je near ptr loc_827631
loc_8276d3:
call near ptr __getptd
add eax, 080h
inc dword ptr [eax]
loc_8276df:
xor eax, eax
inc eax
loc_8276e2:
pop esi
pop ebx
loc_8276e4:
pop edi
leave
ret
.text ends
end
