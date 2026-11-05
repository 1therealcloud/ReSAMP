.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern sub_8030c0:near
extern sub_8032d0:near
extern unk_c9a65c:byte
public _RwImageRead
public loc_802ff3
public loc_80300b
public loc_803023
public loc_803051
public loc_803084
public loc_80308d
.text segment byte public use32 'CODE'
_RwImageRead:
mov eax, dword ptr ds:[_RwEngineInstance]
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 010h]
push esi
push edi
push 03Ah
push ebx
mov esi, ebx
call dword ptr [eax + 0108h]
add esp, 8
test eax, eax
je short loc_802ff3
mov esi, eax
loc_802ff3:
mov ecx, dword ptr ds:[_RwEngineInstance]
push 02Fh
push esi
call dword ptr [ecx + 0108h]
add esp, 8
test eax, eax
je short loc_80300b
mov esi, eax
loc_80300b:
mov edx, dword ptr ds:[_RwEngineInstance]
push 05Ch
push esi
call dword ptr [edx + 0108h]
add esp, 8
test eax, eax
je short loc_803023
mov esi, eax
loc_803023:
mov eax, dword ptr ds:[_RwEngineInstance]
push 02Eh
push esi
call dword ptr [eax + 0108h]
mov edi, eax
add esp, 8
test edi, edi
je short loc_803084
mov ecx, dword ptr ds:[unk_c9a65c]
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr [ecx + edx*1 + 021Ch]
test esi, esi
je short loc_803084
loc_803051:
mov eax, dword ptr ds:[_RwEngineInstance]
push edi
push esi
call dword ptr [eax + 0114h]
add esp, 8
test eax, eax
je short loc_80308d
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [esi + 014h]
push edi
push ecx
call dword ptr [edx + 0114h]
add esp, 8
test eax, eax
je short loc_80308d
mov esi, dword ptr [esi + 030h]
test esi, esi
jne short loc_803051
loc_803084:
pop edi
pop esi
xor eax, eax
pop ebx
add esp, 8
ret
loc_80308d:
mov esi, dword ptr [esi + 028h]
test esi, esi
je short loc_803084
lea eax, [esp + 0Ch]
mov dword ptr [esp + 0Ch], esi
push eax
push offset sub_8032d0
push 5
push ebx
mov dword ptr [esp + 020h], 0
call near ptr sub_8030c0
mov eax, dword ptr [esp + 020h]
add esp, 010h
pop edi
pop esi
pop ebx
add esp, 8
ret
.text ends
end
