.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _TriStripAddEdge:near
extern __rwFreeListCreate:near
public _TriStripBinEntryArrayCreate
public loc_75a0f3
public loc_75a19a
.text segment byte public use32 'CODE'
_TriStripBinEntryArrayCreate:
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
lea eax, [ebp*4]
push 030502h
push eax
call dword ptr [ecx + 0134h]
push 030502h
push 4
push ebp
push 024h
mov edi, eax
call near ptr __rwFreeListCreate
mov ebx, dword ptr [esp + 030h]
mov edx, ebp
shr edx, 1
push 030502h
inc edx
push 4
push edx
push 010h
mov dword ptr [ebx], eax
call near ptr __rwFreeListCreate
add esp, 028h
xor esi, esi
test ebp, ebp
mov dword ptr [ebx + 4], eax
jbe near ptr loc_75a19a
mov eax, dword ptr [esp + 020h]
lea ebp, [eax + 4]
loc_75a0f3:
mov ecx, dword ptr [ebx]
mov edx, dword ptr ds:[_RwEngineInstance]
push 030502h
push ecx
call dword ptr [edx + 0144h]
mov dword ptr [edi + esi*4], eax
mov byte ptr [eax + 020h], 0
mov eax, dword ptr [edi + esi*4]
push edi
push esi
mov dword ptr [eax], esi
mov ecx, dword ptr [edi + esi*4]
xor eax, eax
mov dword ptr [ecx + 014h], eax
mov edx, dword ptr [edi + esi*4]
mov dword ptr [edx + 010h], eax
mov ecx, dword ptr [edi + esi*4]
mov dword ptr [ecx + 018h], eax
mov dx, word ptr [ebp - 2]
mov ax, word ptr [ebp - 4]
mov ecx, dword ptr [esp + 02Ch]
push edx
mov edx, dword ptr [ebx + 4]
push eax
push ecx
push edx
call near ptr _TriStripAddEdge
mov ecx, dword ptr [edi + esi*4]
push edi
push esi
mov dword ptr [ecx + 4], eax
mov dx, word ptr [ebp]
mov ax, word ptr [ebp - 2]
mov ecx, dword ptr [esp + 044h]
push edx
mov edx, dword ptr [ebx + 4]
push eax
push ecx
push edx
call near ptr _TriStripAddEdge
mov ecx, dword ptr [edi + esi*4]
push edi
push esi
mov dword ptr [ecx + 8], eax
mov dx, word ptr [ebp - 4]
mov ax, word ptr [ebp]
mov ecx, dword ptr [esp + 05Ch]
push edx
mov edx, dword ptr [ebx + 4]
push eax
push ecx
push edx
call near ptr _TriStripAddEdge
mov ecx, dword ptr [edi + esi*4]
add esp, 050h
inc esi
add ebp, 014h
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 014h]
cmp esi, eax
jb near ptr loc_75a0f3
loc_75a19a:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
