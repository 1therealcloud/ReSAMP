.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
public CTask_86ED98__m1C
public loc_646ae0
public loc_646ae6
public loc_646b1c
public loc_646b3e
public loc_646b64
public loc_646b66
.text segment byte public use32 'CODE'
CTask_86ED98__m1C:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_646ae0
cmp dword ptr [esi + 010h], 2
jne short loc_646ae6
loc_646ae0:
mov al, 1
pop esi
ret 4
loc_646ae6:
mov eax, dword ptr [eax + 0460h]
test eax, eax
push edi
mov edi, dword ptr [esp + 0Ch]
je short loc_646b1c
mov ecx, eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_646b1c
mov eax, dword ptr [esi + 8]
cmp edi, dword ptr [eax + 0460h]
jne short loc_646b1c
mov byte ptr [eax + 03D0h], 0
mov eax, dword ptr [esi + 8]
mov byte ptr [eax + 03BAh], 0
loc_646b1c:
mov ecx, dword ptr [esi + 010h]
xor al, al
sub ecx, 0
je short loc_646b3e
dec ecx
jne short loc_646b66
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
pop edi
pop esi
mov dword ptr [esp + 4], 0
jmp dword ptr [edx + 0E4h]
loc_646b3e:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push 0
call dword ptr [eax + 0E4h]
test al, al
jne short loc_646b64
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push edi
call dword ptr [edx + 0E8h]
test al, al
jne short loc_646b64
pop edi
pop esi
ret 4
loc_646b64:
mov al, 1
loc_646b66:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
