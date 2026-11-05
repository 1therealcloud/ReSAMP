.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9259c:byte
extern unk_c925b0:byte
public _WorldRemoveClumpLight
public loc_7515cb
public loc_75160d
public loc_751620
.text segment byte public use32 'CODE'
_WorldRemoveClumpLight:
mov eax, dword ptr ds:[unk_c925b0]
push ebx
mov ebx, dword ptr [esp + 8]
add eax, ebx
test eax, eax
je short loc_751620
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [eax]
cmp ecx, edx
jne short loc_751620
push esi
push edi
lea edi, [ebx + 02Ch]
mov dword ptr [eax], 0
mov esi, dword ptr [edi]
cmp esi, edi
je short loc_75160d
loc_7515cb:
mov edx, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
lea eax, [esi - 0Ch]
mov esi, dword ptr [esi]
mov dword ptr [edx], ecx
push eax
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
mov ecx, dword ptr [edx + eax*1 + 4]
push ecx
call dword ptr [eax + 0148h]
add esp, 8
cmp esi, edi
jne short loc_7515cb
loc_75160d:
mov edx, dword ptr [ebx + 038h]
mov eax, dword ptr [ebx + 034h]
pop edi
pop esi
mov dword ptr [edx], eax
mov ecx, dword ptr [ebx + 034h]
mov edx, dword ptr [ebx + 038h]
mov dword ptr [ecx + 4], edx
loc_751620:
mov eax, ebx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
