.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public __rpSkinSplitDataCreate
public loc_7c8a90
public loc_7c8b09
.text segment byte public use32 'CODE'
__rpSkinSplitDataCreate:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
push edi
xor edi, edi
mov eax, dword ptr [esi + 030h]
cmp eax, edi
je short loc_7c8a90
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
loc_7c8a90:
mov ebx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esi + 024h], edi
lea edx, [ebx + ecx*1]
mov dword ptr [esi + 028h], edi
mov dword ptr [esi + 02Ch], edi
mov dword ptr [esi + 030h], edi
mov dword ptr [esi + 034h], edi
mov dword ptr [esi + 038h], edi
mov ecx, dword ptr ds:[_RwEngineInstance]
lea ebp, [eax + edx*2]
push 030116h
push ebp
call dword ptr [ecx + 0134h]
mov edi, eax
add esp, 8
xor eax, eax
mov dword ptr [esi + 030h], edi
test edi, edi
je short loc_7c8b09
mov ecx, ebp
mov edx, ecx
shr ecx, 2
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [esi + 030h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi + 024h], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esi + 02Ch], ecx
add eax, edx
mov dword ptr [esi + 028h], ebx
mov dword ptr [esi + 034h], eax
lea ecx, [eax + ebx*2]
mov eax, esi
mov dword ptr [esi + 038h], ecx
loc_7c8b09:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h
.text ends
end
