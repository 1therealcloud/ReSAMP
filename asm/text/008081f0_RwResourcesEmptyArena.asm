.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern sub_810040:near
extern unk_c9bc58:byte
public _RwResourcesEmptyArena
public loc_80821f
public loc_808230
public loc_80823d
public loc_80826a
public loc_808275
public loc_808282
.text segment byte public use32 'CODE'
_RwResourcesEmptyArena:
mov eax, dword ptr ds:[unk_c9bc58]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
push edi
mov edx, dword ptr [eax + ecx*1 + 014h]
mov eax, dword ptr [eax + ecx*1 + 018h]
mov dword ptr [edx], eax
mov eax, dword ptr ds:[unk_c9bc58]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edi, dword ptr [eax + ecx*1 + 010h]
lea ebx, [eax + ecx*1 + 018h]
cmp edi, ebx
je short loc_808282
push esi
loc_80821f:
mov esi, edi
mov edi, dword ptr [edi]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_808230
push esi
call eax
add esp, 4
loc_808230:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_80823d
mov dword ptr [eax], 0
loc_80823d:
mov eax, dword ptr [esi]
push esi
test eax, eax
je short loc_80826a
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
jmp short loc_808275
loc_80826a:
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
loc_808275:
add esp, 4
cmp edi, ebx
jne short loc_80821f
mov eax, dword ptr ds:[unk_c9bc58]
pop esi
loc_808282:
mov ecx, dword ptr ds:[_RwEngineInstance]
pop edi
pop ebx
lea eax, [eax + ecx*1 + 010h]
mov dword ptr [eax], eax
mov eax, dword ptr ds:[unk_c9bc58]
mov ecx, dword ptr ds:[_RwEngineInstance]
lea edx, [eax + ecx*1 + 010h]
mov dword ptr [eax + ecx*1 + 014h], edx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9bc58]
lea eax, [ecx + eax*1 + 018h]
mov dword ptr [eax], eax
mov eax, dword ptr ds:[unk_c9bc58]
mov ecx, dword ptr ds:[_RwEngineInstance]
lea edx, [eax + ecx*1 + 018h]
mov dword ptr [eax + ecx*1 + 01Ch], edx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9bc58]
mov dword ptr [ecx + eax*1 + 8], 0
mov eax, 1
ret
.text ends
end
