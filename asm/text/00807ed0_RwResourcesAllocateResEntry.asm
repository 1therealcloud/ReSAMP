.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern __rwResHeapAlloc:near
extern sub_810040:near
extern unk_c9bc58:byte
public _RwResourcesAllocateResEntry
public loc_807edd
public loc_807f27
public loc_807f3a
public loc_807f6d
public loc_807f7b
public loc_807fa4
public loc_807fb1
public loc_807fe4
public loc_807ff7
public loc_80807a
public loc_808088
public loc_8080ab
.text segment byte public use32 'CODE'
_RwResourcesAllocateResEntry:
sub esp, 8
push ebx
push esi
push edi
mov edi, dword ptr [esp + 020h]
lea ebx, [edi + 018h]
loc_807edd:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9bc58]
push ebx
mov edx, dword ptr [ecx + eax*1 + 0Ch]
push edx
call near ptr __rwResHeapAlloc
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 8
test eax, eax
jne near ptr loc_807ff7
mov eax, dword ptr ds:[unk_c9bc58]
mov ecx, dword ptr [eax + edx*1 + 020h]
mov esi, dword ptr [ecx + 4]
cmp esi, ecx
je short loc_807f7b
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_807f27
push esi
call eax
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 4
loc_807f27:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_807f3a
mov dword ptr [eax], 0
mov edx, dword ptr ds:[_RwEngineInstance]
loc_807f3a:
mov eax, dword ptr [esi]
push esi
test eax, eax
je short loc_807f6d
mov ecx, dword ptr [esi + 4]
mov dword ptr [ecx], eax
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
mov dword ptr [edx + 4], eax
mov eax, dword ptr ds:[unk_c9bc58]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [esi + 8]
sub dword ptr [eax + ecx*1 + 4], edx
call near ptr sub_810040
add esp, 4
jmp near ptr loc_807edd
loc_807f6d:
call dword ptr [edx + 0138h]
add esp, 4
jmp near ptr loc_807edd
loc_807f7b:
mov ecx, dword ptr [eax + edx*1 + 024h]
mov esi, dword ptr [ecx + 4]
cmp esi, ecx
je near ptr loc_80807a
mov ecx, dword ptr [esi + 8]
lea eax, [eax + edx*1 + 8]
mov edx, dword ptr [eax]
add edx, ecx
mov dword ptr [eax], edx
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_807fa4
push esi
call eax
add esp, 4
loc_807fa4:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_807fb1
mov dword ptr [eax], 0
loc_807fb1:
mov eax, dword ptr [esi]
push esi
test eax, eax
je short loc_807fe4
mov edx, dword ptr [esi + 4]
mov dword ptr [edx], eax
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
mov dword ptr [eax + 4], ecx
mov eax, dword ptr ds:[unk_c9bc58]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [esi + 8]
sub dword ptr [eax + ecx*1 + 4], edx
call near ptr sub_810040
add esp, 4
jmp near ptr loc_807edd
loc_807fe4:
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
jmp near ptr loc_807edd
loc_807ff7:
mov ecx, dword ptr ds:[unk_c9bc58]
mov ecx, dword ptr [ecx + edx*1 + 024h]
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov ecx, dword ptr ds:[unk_c9bc58]
mov edx, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [ecx + edx*1 + 024h]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr ds:[unk_c9bc58]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [edx + ecx*1 + 024h]
mov ecx, dword ptr [edx]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr ds:[unk_c9bc58]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [edx + ecx*1 + 024h]
mov ecx, dword ptr [esp + 018h]
mov dword ptr [edx], eax
mov edx, dword ptr [esp + 024h]
mov dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 8], edi
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], edx
mov edx, dword ptr ds:[unk_c9bc58]
mov esi, dword ptr ds:[_RwEngineInstance]
mov ebx, dword ptr [edx + esi*1 + 4]
add ebx, edi
test ecx, ecx
mov dword ptr [edx + esi*1 + 4], ebx
je short loc_8080ab
pop edi
pop esi
mov dword ptr [ecx], eax
pop ebx
add esp, 8
ret
loc_80807a:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
je short loc_808088
mov dword ptr [eax], 0
loc_808088:
push edi
push 0Ch
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 018h], eax
lea eax, [esp + 014h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
loc_8080ab:
pop edi
pop esi
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
