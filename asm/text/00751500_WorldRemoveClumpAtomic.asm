.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwResourcesFreeResEntry:near
extern unk_c9259c:byte
extern unk_c925a8:byte
public _WorldRemoveClumpAtomic
public loc_751531
public loc_75153d
public loc_751589
public loc_75158d
public loc_751596
.text segment byte public use32 'CODE'
_WorldRemoveClumpAtomic:
mov eax, dword ptr ds:[unk_c925a8]
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
lea ebp, [eax + ebx*1]
test ebp, ebp
je near ptr loc_751596
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [ebp]
cmp ecx, eax
jne short loc_751596
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_751531
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_751531:
push esi
mov esi, dword ptr [ebx + 064h]
push edi
lea edi, [ebx + 064h]
cmp esi, edi
je short loc_75158d
loc_75153d:
mov ecx, dword ptr [esi - 4]
lea eax, [esi - 0Ch]
mov esi, dword ptr [esi]
test ecx, ecx
je short loc_751589
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_751589
mov edx, dword ptr [eax + 010h]
mov ecx, dword ptr [eax + 0Ch]
push eax
mov dword ptr [edx], ecx
mov edx, dword ptr [eax + 0Ch]
mov ecx, dword ptr [eax + 010h]
mov dword ptr [edx + 4], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax]
mov dword ptr [edx], ecx
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9259c]
mov ecx, dword ptr [edx + eax*1]
push ecx
call dword ptr [eax + 0148h]
add esp, 8
loc_751589:
cmp esi, edi
jne short loc_75153d
loc_75158d:
pop edi
mov dword ptr [ebp], 0
pop esi
loc_751596:
mov eax, ebx
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
