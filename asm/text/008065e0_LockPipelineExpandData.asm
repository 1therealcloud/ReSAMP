.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c9bc60:byte
public _LockPipelineExpandData
public loc_80660b
public loc_80668f
public loc_8066ab
public loc_8066e7
public loc_8066f1
public loc_8066f3
public loc_806727
public loc_80674d
public loc_806765
public loc_806784
public loc_8067a1
.text segment byte public use32 'CODE'
_LockPipelineExpandData:
mov edx, dword ptr [esp + 8]
sub esp, 8
push ebx
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
cmp ebp, edx
push edi
je near ptr loc_8066f1
mov ebx, dword ptr [edx + 4]
dec ebx
mov dword ptr [esp + 01Ch], ebx
js near ptr loc_8066e7
lea ebx, [ebx + ebx*4]
shl ebx, 3
loc_80660b:
mov esi, dword ptr [edx + 8]
mov edi, dword ptr [ebp + 8]
add esi, ebx
add edi, ebx
mov ecx, 0Ah
rep movsd
mov eax, dword ptr [ebp + 8]
xor esi, esi
mov dword ptr [eax + ebx*1 + 0Ch], esi
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ecx + ebx*1 + 010h], esi
mov eax, dword ptr [ebp + 8]
mov dword ptr [eax + ebx*1 + 014h], esi
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ecx + ebx*1 + 018h], esi
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + ebx*1 + 024h]
cmp eax, esi
jbe short loc_80668f
mov ecx, dword ptr ds:[_RwEngineInstance]
push 030409h
push eax
call dword ptr [ecx + 0134h]
mov edx, dword ptr [ebp + 8]
add esp, 8
mov dword ptr [edx + ebx*1 + 020h], eax
mov eax, dword ptr [ebp + 8]
add eax, ebx
mov edi, dword ptr [eax + 020h]
cmp edi, esi
je short loc_8066ab
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [eax + 024h]
mov eax, dword ptr [edx + 8]
mov edx, ecx
shr ecx, 2
mov esi, dword ptr [eax + ebx*1 + 020h]
rep movsd
mov ecx, edx
mov edx, dword ptr [esp + 020h]
and ecx, 3
rep movsb
xor esi, esi
loc_80668f:
mov eax, dword ptr [esp + 01Ch]
sub ebx, 028h
dec eax
cmp eax, esi
mov dword ptr [esp + 01Ch], eax
jge near ptr loc_80660b
mov ecx, dword ptr [edx + 4]
mov dword ptr [ebp + 4], ecx
jmp short loc_8066f3
loc_8066ab:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [ebp + 8]
mov dword ptr [esp + 010h], 1
lea eax, [eax + eax*4]
mov edx, dword ptr [ecx + eax*8 + 024h]
push edx
push 080000013h
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 01Ch], eax
lea eax, [esp + 018h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_8066e7:
mov ecx, dword ptr [edx + 4]
xor esi, esi
mov dword ptr [ebp + 4], ecx
jmp short loc_8066f3
loc_8066f1:
xor esi, esi
loc_8066f3:
mov eax, dword ptr ds:[unk_c9bc60]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [eax + ecx*1 + 038h]
mov ecx, dword ptr [ebp + 8]
lea eax, [eax + eax*4]
lea edi, [ecx + eax*8]
mov ecx, dword ptr [edx + 4]
dec ecx
mov dword ptr [esp + 010h], edi
js short loc_806765
mov ebx, ecx
lea eax, [ecx + ecx*4]
shl ebx, 7
shl eax, 3
add ebx, edi
inc ecx
mov dword ptr [esp + 020h], ecx
loc_806727:
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ecx + eax*1 + 8], ebx
mov ecx, dword ptr [edx + 8]
mov edi, dword ptr [ecx + eax*1 + 8]
cmp edi, esi
je short loc_80674d
mov ecx, dword ptr [ebp + 8]
mov esi, edi
mov edi, ecx
mov ecx, 020h
mov edi, dword ptr [edi + eax*1 + 8]
rep movsd
xor esi, esi
loc_80674d:
mov ecx, dword ptr [esp + 020h]
sub ebx, 080h
sub eax, 028h
dec ecx
mov dword ptr [esp + 020h], ecx
jne short loc_806727
mov edi, dword ptr [esp + 010h]
loc_806765:
mov eax, dword ptr ds:[unk_c9bc60]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [eax + ecx*1 + 038h]
xor ecx, ecx
shl eax, 7
add eax, edi
mov edi, dword ptr [edx + 4]
cmp edi, esi
jbe short loc_8067a1
xor edi, edi
loc_806784:
mov dword ptr [eax], esi
mov dword ptr [eax + 4], esi
mov dword ptr [eax + 8], esi
mov ebx, dword ptr [ebp + 8]
inc ecx
mov dword ptr [ebx + edi*1 + 01Ch], eax
mov ebx, dword ptr [edx + 4]
add eax, 0Ch
add edi, 028h
cmp ecx, ebx
jb short loc_806784
loc_8067a1:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret
db 090h,090h
.text ends
end
