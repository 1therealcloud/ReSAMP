.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?IsExceptionObjectToBeDestroyed@@YAHPAX@Z:near
extern ___DestructExceptionObject:near
extern __getptd:near
extern sub_821748:near
public ___CxxDetectRethrow
public loc_8271c6
public loc_827237
public loc_82724d
.text segment byte public use32 'CODE'
___CxxDetectRethrow:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_8271c6
mov eax, dword ptr [eax]
cmp dword ptr [eax], 0E06D7363h
jne short loc_8271c6
cmp dword ptr [eax + 010h], 3
jne short loc_8271c6
cmp dword ptr [eax + 014h], 019930520h
jne short loc_8271c6
cmp dword ptr [eax + 01Ch], 0
jne short loc_8271c6
xor eax, eax
inc eax
ret
loc_8271c6:
xor eax, eax
ret
push esi
mov esi, dword ptr [esp + 8]
cmp dword ptr [esi + 8], -1
je short loc_82724d
push esi
call near ptr sub_821748
cmp dword ptr [esp + 010h], 0
pop ecx
jne short loc_827237
call near ptr __getptd
mov eax, dword ptr [eax + 078h]
cmp dword ptr [eax], 0E06D7363h
jne short loc_827237
call near ptr __getptd
mov eax, dword ptr [eax + 078h]
cmp dword ptr [eax + 010h], 3
jne short loc_827237
call near ptr __getptd
mov eax, dword ptr [eax + 078h]
cmp dword ptr [eax + 014h], 019930520h
jne short loc_827237
call near ptr __getptd
mov eax, dword ptr [eax + 078h]
push dword ptr [eax + 018h]
call near ptr ?IsExceptionObjectToBeDestroyed@@YAHPAX@Z
test eax, eax
pop ecx
je short loc_827237
push 1
call near ptr __getptd
push dword ptr [eax + 078h]
call near ptr ___DestructExceptionObject
pop ecx
pop ecx
loc_827237:
call near ptr __getptd
mov ecx, dword ptr [esi + 8]
mov dword ptr [eax + 078h], ecx
call near ptr __getptd
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [eax + 07Ch], ecx
loc_82724d:
pop esi
ret
push 010h
pop eax
ret
.text ends
end
