.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c97b7c:byte
extern unk_c97b84:byte
public _RwD3D9DestroyVertexBuffer
public loc_7f56bb
public loc_7f56d1
public loc_7f56e4
public loc_7f5704
public loc_7f570a
public loc_7f5747
public loc_7f574a
public loc_7f5750
public loc_7f5765
public loc_7f576a
public loc_7f5778
public loc_7f5798
public loc_7f57a4
public loc_7f57b1
public loc_7f57be
public loc_7f57cd
.text segment byte public use32 'CODE'
_RwD3D9DestroyVertexBuffer:
push ecx
push ebx
push ebp
mov ebp, dword ptr ds:[unk_c97b7c]
push esi
test ebp, ebp
push edi
mov dword ptr [esp + 010h], ebp
je near ptr loc_7f574a
mov eax, dword ptr [esp + 018h]
loc_7f56bb:
cmp eax, dword ptr [ebp]
je short loc_7f56d1
mov ebp, dword ptr [ebp + 0Ch]
test ebp, ebp
jne short loc_7f56bb
pop edi
mov dword ptr [esp + 0Ch], ebp
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_7f56d1:
mov esi, dword ptr [ebp + 4]
mov edi, dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 010h], ebp
test esi, esi
je short loc_7f570a
loc_7f56e4:
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 0Ch]
cmp edx, eax
jne short loc_7f5704
mov eax, dword ptr [esi]
mov edx, dword ptr [esi + 4]
add edx, eax
cmp edx, edi
je short loc_7f5750
lea edx, [ebx + edi*1]
cmp edx, eax
je short loc_7f5750
loc_7f5704:
test ecx, ecx
mov esi, ecx
jne short loc_7f56e4
loc_7f570a:
mov eax, dword ptr ds:[unk_c97b84]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 030411h
push eax
call dword ptr [ecx + 0144h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax], edi
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], edx
mov ecx, dword ptr [ebp + 4]
mov dword ptr [eax + 010h], 0
mov dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [ebp + 4]
add esp, 8
test ecx, ecx
je short loc_7f5747
mov dword ptr [ecx + 010h], eax
loc_7f5747:
mov dword ptr [ebp + 4], eax
loc_7f574a:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_7f5750:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
lea edx, [ecx + eax*1]
cmp edx, edi
je short loc_7f5765
lea edx, [ebx + edi*1]
cmp edx, ecx
jne short loc_7f576a
mov dword ptr [esi], edi
loc_7f5765:
add eax, ebx
mov dword ptr [esi + 4], eax
loc_7f576a:
mov edi, dword ptr [esi]
mov ebx, dword ptr [esi + 4]
mov edx, esi
mov esi, dword ptr [ebp + 4]
test esi, esi
je short loc_7f574a
loc_7f5778:
mov eax, dword ptr [esp + 020h]
mov ebp, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 0Ch]
cmp ebp, eax
jne short loc_7f5798
mov eax, dword ptr [esi]
mov ebp, dword ptr [esi + 4]
add ebp, eax
cmp ebp, edi
je short loc_7f57a4
lea ebp, [ebx + edi*1]
cmp ebp, eax
je short loc_7f57a4
loc_7f5798:
test ecx, ecx
mov esi, ecx
jne short loc_7f5778
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_7f57a4:
mov eax, dword ptr [edx + 010h]
test eax, eax
je short loc_7f57b1
mov ecx, dword ptr [edx + 0Ch]
mov dword ptr [eax + 0Ch], ecx
loc_7f57b1:
mov eax, dword ptr [edx + 0Ch]
test eax, eax
je short loc_7f57be
mov ecx, dword ptr [edx + 010h]
mov dword ptr [eax + 010h], ecx
loc_7f57be:
mov ebp, dword ptr [esp + 010h]
cmp dword ptr [ebp + 4], edx
jne short loc_7f57cd
mov eax, dword ptr [edx + 0Ch]
mov dword ptr [ebp + 4], eax
loc_7f57cd:
mov ecx, dword ptr ds:[unk_c97b84]
push edx
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0148h]
add esp, 8
jmp near ptr loc_7f5750
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
