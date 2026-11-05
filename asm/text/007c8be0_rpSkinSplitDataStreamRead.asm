.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwStreamReadInt32:near
extern _Z12RwStreamReadP8RwStreamPvj:near
public __rpSkinSplitDataStreamRead
public loc_7c8c0e
public loc_7c8c2a
public loc_7c8c46
public loc_7c8c81
public loc_7c8d2f
public loc_7c8d33
public loc_7c8d35
.text segment byte public use32 'CODE'
__rpSkinSplitDataStreamRead:
mov eax, dword ptr [esp + 8]
sub esp, 018h
lea ecx, [esp + 0Ch]
push ebx
push ebp
mov ebp, dword ptr [esp + 024h]
push esi
push edi
push 4
push ecx
push ebp
lea esi, [eax + 024h]
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7c8c0e
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_7c8c0e:
lea edx, [esp + 014h]
push 4
push edx
push ebp
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7c8c2a
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_7c8c2a:
lea eax, [esp + 018h]
push 4
push eax
push ebp
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7c8c46
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_7c8c46:
mov ebx, dword ptr [esp + 014h]
xor edi, edi
cmp ebx, edi
jle near ptr loc_7c8d33
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 030h]
mov ebp, dword ptr [esp + 018h]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx]
cmp eax, edi
mov dword ptr [esp + 010h], edx
je short loc_7c8c81
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
loc_7c8c81:
mov eax, dword ptr [esp + 010h]
lea edx, [ebx + ebp*1]
mov dword ptr [esi], edi
mov dword ptr [esi + 4], edi
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi + 010h], edi
mov dword ptr [esi + 014h], edi
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [eax + edx*2]
push 030116h
push eax
mov dword ptr [esp + 028h], eax
call dword ptr [ecx + 0134h]
mov edi, eax
add esp, 8
xor eax, eax
mov dword ptr [esi + 0Ch], edi
test edi, edi
je short loc_7c8d35
mov ecx, dword ptr [esp + 020h]
mov edx, ecx
shr ecx, 2
rep stosd
mov ecx, edx
mov edx, dword ptr [esp + 010h]
and ecx, 3
rep stosb
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [esi], eax
mov dword ptr [esi + 4], ebx
lea eax, [ecx + edx*1]
mov edx, dword ptr [esp + 030h]
mov dword ptr [esi + 010h], eax
mov ecx, ebp
lea eax, [eax + ebx*2]
mov dword ptr [esi + 8], ebp
mov dword ptr [esi + 014h], eax
mov eax, ebx
add ecx, eax
mov eax, dword ptr [edx]
mov edx, dword ptr [esp + 02Ch]
lea eax, [eax + ecx*2]
mov ecx, dword ptr [esi + 0Ch]
push eax
push ecx
push edx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
test eax, eax
jne short loc_7c8d2f
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [eax + 0138h]
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_7c8d2f:
mov ebp, dword ptr [esp + 02Ch]
loc_7c8d33:
mov eax, ebp
loc_7c8d35:
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
db 090h,090h,090h
.text ends
end
