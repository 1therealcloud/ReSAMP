.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern unk_c9a65c:byte
extern unk_c9a660:byte
public __rwImageClose
public loc_802532
public loc_80256e
public loc_80257a
public loc_8025b8
public loc_8025e9
public loc_802608
.text segment byte public use32 'CODE'
__rwImageClose:
mov edx, dword ptr ds:[unk_c9a65c]
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
xor esi, esi
mov ecx, dword ptr [edx + eax*1 + 0210h]
cmp ecx, esi
je short loc_802532
push ecx
call dword ptr [eax + 0138h]
mov eax, dword ptr ds:[unk_c9a65c]
mov ecx, dword ptr ds:[_RwEngineInstance]
add esp, 4
mov dword ptr [eax + ecx*1 + 0210h], esi
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9a65c]
mov dword ptr [eax + edx*1 + 0214h], esi
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
loc_802532:
mov ecx, dword ptr [edx + eax*1 + 4]
cmp ecx, esi
je short loc_80256e
push ecx
call dword ptr [eax + 0138h]
mov ecx, dword ptr ds:[unk_c9a65c]
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 4
mov dword ptr [ecx + edx*1 + 4], esi
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
mov dword ptr [ecx + eax*1 + 8], esi
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
loc_80256e:
mov ecx, dword ptr [edx + eax*1 + 021Ch]
cmp ecx, esi
je short loc_8025b8
push edi
loc_80257a:
mov edi, dword ptr [ecx + 030h]
push ecx
mov dword ptr [edx + eax*1 + 021Ch], edi
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
mov ecx, dword ptr [edx + eax*1 + 0218h]
push ecx
call dword ptr [eax + 0148h]
mov edx, dword ptr ds:[unk_c9a65c]
mov eax, dword ptr ds:[_RwEngineInstance]
add esp, 8
mov ecx, dword ptr [edx + eax*1 + 021Ch]
cmp ecx, esi
jne short loc_80257a
pop edi
loc_8025b8:
mov ecx, dword ptr [edx + eax*1 + 0218h]
cmp ecx, esi
je short loc_8025e9
push ecx
call near ptr _RwFreeListDestroy
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9a65c]
add esp, 4
mov dword ptr [eax + edx*1 + 0218h], esi
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
loc_8025e9:
mov eax, dword ptr [edx + eax*1]
cmp eax, esi
je short loc_802608
push eax
call near ptr _RwFreeListDestroy
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
add esp, 4
mov dword ptr [edx + ecx*1], esi
loc_802608:
mov eax, dword ptr ds:[unk_c9a660]
pop esi
dec eax
mov dword ptr ds:[unk_c9a660], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
