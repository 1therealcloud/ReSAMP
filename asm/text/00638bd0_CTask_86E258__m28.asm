.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern dummy_633220:near
extern sub_638ae0:near
public CTask_86E258__m28
public loc_638c12
public loc_638c35
public loc_638c47
public loc_638c6a
public loc_638c7f
public loc_638c8f
public loc_638ca8
public loc_638cb8
public loc_638d0a
public loc_638d1b
.text segment byte public use32 'CODE'
CTask_86E258__m28:
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
mov ebx, ecx
call dword ptr [eax + 010h]
sub eax, 0F7h
je near ptr loc_638cb8
dec eax
je short loc_638c35
dec eax
jne near ptr loc_638d1b
mov eax, dword ptr [esi + 010h]
test eax, eax
mov edi, dword ptr [esp + 010h]
jne short loc_638c12
push edi
mov ecx, esi
call near ptr sub_638ae0
mov eax, dword ptr [esi + 010h]
test eax, eax
je near ptr loc_638d1b
loc_638c12:
mov ecx, dword ptr [esi + 018h]
mov al, byte ptr [ecx + 020h]
test al, al
je near ptr loc_638d1b
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 0
push edi
call dword ptr [edx + 018h]
pop edi
pop esi
mov eax, ebx
pop ebx
ret 4
loc_638c35:
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_638c47
mov byte ptr [esi + 014h], al
mov dword ptr [esi + 018h], eax
jmp near ptr loc_638d0a
loc_638c47:
mov eax, dword ptr [eax + 047Ch]
push 0F6h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_638c6a
mov ecx, esi
call near ptr dummy_633220
jmp near ptr loc_638d0a
loc_638c6a:
mov al, byte ptr [esi + 014h]
test al, al
je short loc_638ca8
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + 047Ch]
push 0F8h
loc_638c7f:
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je near ptr loc_638d1b
loc_638c8f:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 0
push eax
call dword ptr [edx + 018h]
pop edi
pop esi
mov eax, ebx
pop ebx
ret 4
loc_638ca8:
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + 047Ch]
push 0F7h
jmp short loc_638c7f
loc_638cb8:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_638c8f
mov eax, dword ptr [eax + 047Ch]
push 0F6h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_638c8f
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + 047Ch]
push 0F7h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_638d1b
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [edx + 047Ch]
push 0F8h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_638d1b
loc_638d0a:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [ecx]
push 0
push 0
push edx
call dword ptr [eax + 018h]
loc_638d1b:
pop edi
pop esi
mov eax, ebx
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
