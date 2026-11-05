.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern _lastTxdIndex:byte
public _ZN9CTxdStore11FindTxdSlotEPKc
public loc_731880
public loc_731891
public loc_731899
public loc_7318b0
public loc_7318c1
public loc_7318c9
public loc_7318d1
.text segment byte public use32 'CODE'
_ZN9CTxdStore11FindTxdSlotEPKc:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
push edi
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov ebx, dword ptr ds:[_lastTxdIndex]
mov edi, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov ebp, eax
mov eax, ebx
add esp, 4
test eax, eax
jl short loc_731899
mov esi, dword ptr [edi + 4]
lea edx, [eax + eax*2]
shl edx, 2
mov edi, edi
loc_731880:
cmp byte ptr [esi + eax*1], 0
js short loc_731891
mov ecx, dword ptr [edi]
add ecx, edx
je short loc_731891
cmp dword ptr [ecx + 8], ebp
je short loc_7318d1
loc_731891:
dec eax
sub edx, 0Ch
test eax, eax
jge short loc_731880
loc_731899:
mov esi, dword ptr [edi + 8]
lea eax, [ebx + 1]
cmp eax, esi
jge short loc_7318c9
mov ebx, dword ptr [edi + 4]
lea edx, [eax + eax*2]
shl edx, 2
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_7318b0:
cmp byte ptr [ebx + eax*1], 0
js short loc_7318c1
mov ecx, dword ptr [edi]
add ecx, edx
je short loc_7318c1
cmp dword ptr [ecx + 8], ebp
je short loc_7318d1
loc_7318c1:
inc eax
add edx, 0Ch
cmp eax, esi
jl short loc_7318b0
loc_7318c9:
pop edi
pop esi
pop ebp
or eax, 0FFFFFFFFh
pop ebx
ret
loc_7318d1:
pop edi
pop esi
pop ebp
mov dword ptr ds:[_lastTxdIndex], eax
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
