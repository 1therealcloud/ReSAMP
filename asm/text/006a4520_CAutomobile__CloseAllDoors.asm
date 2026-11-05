.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public CAutomobile__CloseAllDoors
public loc_6a454e
public loc_6a4575
public loc_6a459c
public loc_6a45bd
.text segment byte public use32 'CODE'
CAutomobile__CloseAllDoors:
push esi
mov esi, ecx
movsx eax, word ptr [esi + 022h]
mov edx, dword ptr [esi]
push edi
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push 2
call dword ptr [edx + 098h]
test al, al
jne short loc_6a454e
mov eax, dword ptr [esi]
push 1
push 0
push 2
push 0Ah
push 0
mov ecx, esi
call dword ptr [eax + 06Ch]
loc_6a454e:
cmp byte ptr [edi + 04Ch], 1
jle short loc_6a45bd
mov edx, dword ptr [esi]
push 3
mov ecx, esi
call dword ptr [edx + 098h]
test al, al
jne short loc_6a4575
mov eax, dword ptr [esi]
push 1
push 0
push 3
push 8
push 0
mov ecx, esi
call dword ptr [eax + 06Ch]
loc_6a4575:
cmp byte ptr [edi + 04Ch], 2
jle short loc_6a45bd
mov edx, dword ptr [esi]
push 4
mov ecx, esi
call dword ptr [edx + 098h]
test al, al
jne short loc_6a459c
mov eax, dword ptr [esi]
push 1
push 0
push 4
push 0Bh
push 0
mov ecx, esi
call dword ptr [eax + 06Ch]
loc_6a459c:
mov edx, dword ptr [esi]
push 5
mov ecx, esi
call dword ptr [edx + 098h]
test al, al
jne short loc_6a45bd
mov eax, dword ptr [esi]
push 1
push 0
push 5
push 9
push 0
mov ecx, esi
call dword ptr [eax + 06Ch]
loc_6a45bd:
pop edi
pop esi
ret
.text ends
end
