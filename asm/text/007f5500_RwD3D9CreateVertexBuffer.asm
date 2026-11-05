.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _DefaultVBSize:byte
extern _RwEngineInstance:byte
extern __RwD3DDevice:byte
extern unk_c97b7c:byte
extern unk_c97b80:byte
extern unk_c97b84:byte
extern unk_c97b88:byte
public _RwD3D9CreateVertexBuffer
public loc_7f5514
public loc_7f551f
public loc_7f5552
public loc_7f555d
public loc_7f556d
public loc_7f55aa
public loc_7f55e6
public loc_7f55fd
public loc_7f5627
public loc_7f565b
public loc_7f5668
public loc_7f5673
public loc_7f568a
.text segment byte public use32 'CODE'
_RwD3D9CreateVertexBuffer:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
push edi
mov edi, dword ptr ds:[unk_c97b7c]
xor ebp, ebp
cmp edi, ebp
je short loc_7f551f
loc_7f5514:
cmp ebx, dword ptr [edi]
je short loc_7f5552
mov edi, dword ptr [edi + 0Ch]
cmp edi, ebp
jne short loc_7f5514
loc_7f551f:
mov eax, dword ptr ds:[unk_c97b80]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 030411h
push eax
call dword ptr [ecx + 0144h]
mov edi, eax
add esp, 8
mov dword ptr [edi], ebx
mov dword ptr [edi + 4], ebp
mov dword ptr [edi + 8], ebp
mov edx, dword ptr ds:[unk_c97b7c]
mov dword ptr [edi + 0Ch], edx
mov dword ptr ds:[unk_c97b7c], edi
loc_7f5552:
mov esi, dword ptr [edi + 4]
cmp esi, ebp
mov ebp, dword ptr [esp + 018h]
je short loc_7f556d
loc_7f555d:
cmp dword ptr [esi + 4], ebp
jae near ptr loc_7f5627
mov esi, dword ptr [esi + 0Ch]
test esi, esi
jne short loc_7f555d
loc_7f556d:
mov eax, dword ptr ds:[unk_c97b84]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 030411h
push eax
call dword ptr [ecx + 0144h]
mov esi, eax
add esp, 8
mov dword ptr [esi], 0
mov edx, dword ptr ds:[_DefaultVBSize]
lea eax, [edx + ebx*1 - 1]
xor edx, edx
div ebx
imul eax, ebx
cmp ebp, eax
mov dword ptr [esi + 4], eax
jb short loc_7f55aa
mov dword ptr [esi + 4], ebp
loc_7f55aa:
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [esi + 4]
lea ebx, [esi + 8]
push 0
mov ecx, dword ptr [eax]
push ebx
push 1
push 0
push 8
push edx
push eax
call dword ptr [ecx + 068h]
test eax, eax
je short loc_7f55e6
mov eax, dword ptr ds:[unk_c97b84]
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
push eax
call dword ptr [ecx + 0148h]
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7f55e6:
mov edx, dword ptr [edi + 4]
mov dword ptr [esi + 010h], 0
mov dword ptr [esi + 0Ch], edx
mov eax, dword ptr [edi + 4]
test eax, eax
je short loc_7f55fd
mov dword ptr [eax + 010h], esi
loc_7f55fd:
mov dword ptr [edi + 4], esi
mov eax, dword ptr ds:[unk_c97b88]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 030411h
push eax
call dword ptr [ecx + 0144h]
mov edx, dword ptr [ebx]
add esp, 8
mov dword ptr [eax], edx
mov ecx, dword ptr [edi + 8]
mov dword ptr [eax + 4], ecx
mov dword ptr [edi + 8], eax
loc_7f5627:
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 020h]
mov dword ptr [eax], edx
mov eax, dword ptr [esi]
mov dword ptr [ecx], eax
mov edx, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
add eax, ebp
sub edx, eax
mov dword ptr [esi], eax
add ecx, edx
mov eax, ecx
mov dword ptr [esi + 4], ecx
test eax, eax
ja short loc_7f568a
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_7f565b
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [eax + 0Ch], ecx
loc_7f565b:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_7f5668
mov edx, dword ptr [esi + 010h]
mov dword ptr [eax + 010h], edx
loc_7f5668:
cmp dword ptr [edi + 4], esi
jne short loc_7f5673
mov eax, dword ptr [esi + 0Ch]
mov dword ptr [edi + 4], eax
loc_7f5673:
mov ecx, dword ptr ds:[unk_c97b84]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
push ecx
call dword ptr [edx + 0148h]
add esp, 8
loc_7f568a:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
