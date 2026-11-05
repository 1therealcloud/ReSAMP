.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _Z13FindPlayerPedi:near
extern _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh:near
extern _ZN10FxSystem_c4KillEv:near
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CRadar18ClearBlipForEntityE9eBlipTypei:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern sub_506ed0:near
public CProjectileInfo__RemoveProjectile
public loc_738916
public loc_738927
public loc_73892a
public loc_73896a
public loc_738991
public loc_738994
public loc_7389c1
public loc_7389cd
public loc_7389d0
public loc_7389f7
public loc_738a19
public loc_738a1c
public loc_738a41
public loc_738a4a
public loc_738a4d
public loc_738a72
public loc_738a83
public loc_738a86
public loc_738aab
public loc_738aac
public loc_738ab6
public loc_738acd
public loc_738b13
.text segment byte public use32 'CODE'
CProjectileInfo__RemoveProjectile:
push ebp
mov ebp, dword ptr [esp + 8]
mov eax, dword ptr [ebp]
cmp eax, 010h
push esi
mov esi, dword ptr [esp + 010h]
push edi
jne short loc_738916
mov eax, dword ptr [esi + 014h]
test eax, eax
je near ptr loc_738a83
add eax, 030h
jmp near ptr loc_738a86
loc_738916:
cmp eax, 012h
jne short loc_73896a
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_738927
add eax, 030h
jmp short loc_73892a
loc_738927:
lea eax, [esi + 4]
loc_73892a:
mov ecx, dword ptr [eax]
push 0
push 0BF800000h
push 1
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [ebp + 4]
push 1
push ecx
push 0
mov dword ptr [edx + 8], eax
call near ptr _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh
add esp, 028h
push esi
mov ecx, offset AudioEngine
call near ptr sub_506ed0
jmp near ptr loc_738ab6
loc_73896a:
cmp eax, 013h
jne near ptr loc_7389f7
mov ecx, dword ptr [ebp + 4]
test ecx, ecx
je short loc_7389c1
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 2
jne short loc_7389c1
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_738991
add eax, 030h
jmp short loc_738994
loc_738991:
lea eax, [esi + 4]
loc_738994:
mov edi, dword ptr [eax]
mov ecx, dword ptr [ecx + 0460h]
push 0
push 0BF800000h
push 1
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], edi
mov edi, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], eax
push 2
jmp near ptr loc_738aab
loc_7389c1:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_7389cd
add eax, 030h
jmp short loc_7389d0
loc_7389cd:
lea eax, [esi + 4]
loc_7389d0:
mov edi, dword ptr [eax]
push 0
push 0BF800000h
push 1
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], edi
mov edi, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], eax
push 2
jmp near ptr loc_738aab
loc_7389f7:
cmp eax, 014h
jne short loc_738a72
mov edi, dword ptr [ebp + 4]
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
mov eax, dword ptr [esi + 014h]
jne short loc_738a41
test eax, eax
je short loc_738a19
add eax, 030h
jmp short loc_738a1c
loc_738a19:
lea eax, [esi + 4]
loc_738a1c:
mov edx, dword ptr [eax]
push 0
push 0BF800000h
push 1
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
push 2
mov dword ptr [ecx + 8], eax
push edi
jmp short loc_738aac
loc_738a41:
test eax, eax
je short loc_738a4a
add eax, 030h
jmp short loc_738a4d
loc_738a4a:
lea eax, [esi + 4]
loc_738a4d:
mov edx, dword ptr [eax]
push 0
push 0BF800000h
push 1
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
push 3
mov dword ptr [ecx + 8], eax
push edi
jmp short loc_738aac
loc_738a72:
cmp eax, 015h
jne short loc_738ab6
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_738a83
add eax, 030h
jmp short loc_738a86
loc_738a83:
lea eax, [esi + 4]
loc_738a86:
mov edx, dword ptr [eax]
push 0
push 0BF800000h
push 1
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [ebp + 4]
push 0
loc_738aab:
push ecx
loc_738aac:
push 0
call near ptr _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh
add esp, 028h
loc_738ab6:
mov ecx, dword ptr [ebp + 020h]
test ecx, ecx
mov byte ptr [ebp + 010h], 0
je short loc_738acd
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [ebp + 020h], 0
loc_738acd:
mov edi, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov edx, dword ptr [edi]
mov ecx, esi
sub ecx, edx
mov eax, 013E22CBDh
imul ecx
mov ecx, dword ptr [edi + 4]
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
movzx eax, byte ptr [ecx + edx*1]
shl edx, 8
add eax, edx
push eax
push 3
call near ptr _ZN6CRadar18ClearBlipForEntityE9eBlipTypei
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
add esp, 0Ch
test esi, esi
je short loc_738b13
mov edx, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [edx]
loc_738b13:
pop edi
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
