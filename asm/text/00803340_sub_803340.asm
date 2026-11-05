.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9a65c:byte
public sub_803340
public loc_803371
public loc_8033bd
public loc_8033c3
public loc_8033cf
.text segment byte public use32 'CODE'
sub_803340:
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
push ebx
call dword ptr [eax + 0120h]
mov ecx, dword ptr ds:[unk_c9a65c]
mov edx, dword ptr ds:[_RwEngineInstance]
mov edi, eax
add esp, 4
mov esi, dword ptr [ecx + edx*1 + 021Ch]
add edi, ebx
test esi, esi
je short loc_8033bd
loc_803371:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push edi
call dword ptr [eax + 0F8h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [ecx + 0C4h]
add esp, 0Ch
test eax, eax
jne short loc_8033c3
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [esi + 014h]
push edx
push edi
call dword ptr [eax + 0F8h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [ecx + 0C4h]
add esp, 0Ch
test eax, eax
jne short loc_8033cf
mov esi, dword ptr [esi + 030h]
test esi, esi
jne short loc_803371
loc_8033bd:
pop edi
mov eax, ebx
pop esi
pop ebx
ret
loc_8033c3:
mov edx, dword ptr [esp + 014h]
pop edi
xor eax, eax
mov dword ptr [edx], esi
pop esi
pop ebx
ret
loc_8033cf:
mov eax, dword ptr [esp + 014h]
add esi, 014h
pop edi
mov dword ptr [eax], esi
pop esi
xor eax, eax
pop ebx
ret
db 090h,090h
.text ends
end
