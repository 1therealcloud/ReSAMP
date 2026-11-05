.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9a65c:byte
public _RwImageWrite
public loc_803565
public loc_803591
public loc_803598
public loc_80359f
public loc_8035a5
.text segment byte public use32 'CODE'
_RwImageWrite:
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push esi
push edi
push 02Eh
push ebx
call dword ptr [eax + 0108h]
mov edi, eax
add esp, 8
test edi, edi
je short loc_80359f
mov ecx, dword ptr ds:[unk_c9a65c]
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr [ecx + edx*1 + 021Ch]
test esi, esi
je short loc_80359f
loc_803565:
mov eax, dword ptr ds:[_RwEngineInstance]
push edi
push esi
call dword ptr [eax + 0114h]
add esp, 8
test eax, eax
je short loc_803591
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [esi + 014h]
push edi
push ecx
call dword ptr [edx + 0114h]
add esp, 8
test eax, eax
jne short loc_803598
loc_803591:
mov eax, dword ptr [esi + 02Ch]
test eax, eax
jne short loc_8035a5
loc_803598:
mov esi, dword ptr [esi + 030h]
test esi, esi
jne short loc_803565
loc_80359f:
pop edi
pop esi
xor eax, eax
pop ebx
ret
loc_8035a5:
mov eax, dword ptr [esp + 010h]
push ebx
push eax
call dword ptr [esi + 02Ch]
add esp, 8
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
