.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CObject__handleOf:near
extern _ZN10FxSystem_c4KillEv:near
extern _ZN15CProjectileInfo15ms_apProjectileE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CRadar18ClearBlipForEntityE9eBlipTypei:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern gaProjectileInfo:byte
extern unk_c89190:byte
public _ZN15CProjectileInfo19IsProjectileInRangeEffffffb
public loc_739880
public loc_7398ab
public loc_7398b8
public loc_7398d3
public loc_7398ee
public loc_73990a
public loc_739922
public loc_73993a
public loc_739965
public loc_73998a
.text segment byte public use32 'CODE'
_ZN15CProjectileInfo19IsProjectileInRangeEffffffb:
push ecx
push ebx
push ebp
push esi
xor ebx, ebx
push edi
mov byte ptr [esp + 013h], bl
mov edi, offset gaProjectileInfo
mov ebp, offset _ZN15CProjectileInfo15ms_apProjectileE
jmp short loc_739880
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_739880:
cmp byte ptr [edi + 010h], bl
mov esi, dword ptr [ebp]
je near ptr loc_73998a
mov eax, dword ptr [edi]
cmp eax, 013h
je short loc_7398ab
cmp eax, 014h
je short loc_7398ab
cmp eax, 012h
je short loc_7398ab
cmp eax, 011h
je short loc_7398ab
cmp eax, 010h
jne near ptr loc_73998a
loc_7398ab:
mov ecx, dword ptr [esi + 014h]
cmp ecx, ebx
lea eax, [ecx + 030h]
jne short loc_7398b8
lea eax, [esi + 4]
loc_7398b8:
fld dword ptr [eax]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 1
jne near ptr loc_73998a
cmp ecx, ebx
lea eax, [ecx + 030h]
jne short loc_7398d3
lea eax, [esi + 4]
loc_7398d3:
fld dword ptr [eax]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp near ptr loc_73998a
cmp ecx, ebx
lea eax, [ecx + 030h]
jne short loc_7398ee
lea eax, [esi + 4]
loc_7398ee:
fld dword ptr [eax + 4]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 1
jne near ptr loc_73998a
cmp ecx, ebx
lea eax, [ecx + 030h]
jne short loc_73990a
lea eax, [esi + 4]
loc_73990a:
fld dword ptr [eax + 4]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jp short loc_73998a
cmp ecx, ebx
lea eax, [ecx + 030h]
jne short loc_739922
lea eax, [esi + 4]
loc_739922:
fld dword ptr [eax + 8]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 1
jne short loc_73998a
cmp ecx, ebx
lea eax, [ecx + 030h]
jne short loc_73993a
lea eax, [esi + 4]
loc_73993a:
fld dword ptr [eax + 8]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 041h
jp short loc_73998a
cmp byte ptr [esp + 030h], bl
mov byte ptr [esp + 013h], 1
je short loc_73998a
mov ecx, dword ptr [edi + 020h]
cmp ecx, ebx
mov byte ptr [edi + 010h], bl
je short loc_739965
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [edi + 020h], ebx
loc_739965:
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
push esi
call near ptr _CPool_CObject__handleOf
push eax
push 3
call near ptr _ZN6CRadar18ClearBlipForEntityE9eBlipTypei
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov eax, dword ptr [esi]
add esp, 0Ch
push 1
mov ecx, esi
call dword ptr [eax]
loc_73998a:
add ebp, 4
add edi, 024h
cmp ebp, offset unk_c89190
jl near ptr loc_739880
mov al, byte ptr [esp + 013h]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
