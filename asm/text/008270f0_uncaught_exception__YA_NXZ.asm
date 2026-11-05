.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
extern sub_8216ff:near
public ?__uncaught_exception@@YA_NXZ
public loc_82713c
public loc_827167
public loc_82716f
public loc_827197
.text segment byte public use32 'CODE'
?__uncaught_exception@@YA_NXZ:
call near ptr __getptd
xor ecx, ecx
cmp dword ptr [eax + 080h], ecx
setne cl
mov al, cl
ret
mov eax, dword ptr [esp + 4]
test eax, eax
push esi
push edi
mov edi, dword ptr [esp + 010h]
je short loc_827167
mov esi, dword ptr [eax]
test esi, esi
je short loc_827167
cmp dword ptr [esi], 0E06D7363h
jne short loc_82713c
cmp dword ptr [esi + 010h], 3
jne short loc_82713c
cmp dword ptr [esi + 014h], 019930520h
jne short loc_82713c
cmp dword ptr [esi + 01Ch], 0
jne short loc_82713c
call near ptr __getptd
mov esi, dword ptr [eax + 078h]
loc_82713c:
push dword ptr [esi + 018h]
push edi
call near ptr sub_8216ff
pop ecx
pop ecx
call near ptr __getptd
mov eax, dword ptr [eax + 078h]
mov dword ptr [edi + 8], eax
call near ptr __getptd
mov eax, dword ptr [eax + 07Ch]
mov dword ptr [edi + 0Ch], eax
call near ptr __getptd
mov dword ptr [eax + 078h], esi
jmp short loc_82716f
loc_827167:
or dword ptr [edi + 8], 0FFFFFFFFh
or dword ptr [edi + 0Ch], 0FFFFFFFFh
loc_82716f:
call near ptr __getptd
add eax, 080h
dec dword ptr [eax]
call near ptr __getptd
cmp dword ptr [eax + 080h], 0
pop edi
pop esi
jge short loc_827197
call near ptr __getptd
and dword ptr [eax + 080h], 0
loc_827197:
xor eax, eax
inc eax
ret
.text ends
end
