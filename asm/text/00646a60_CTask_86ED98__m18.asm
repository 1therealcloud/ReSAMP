.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_86ED98__m18
public loc_646a72
public loc_646aa1
.text segment byte public use32 'CODE'
CTask_86ED98__m18:
mov eax, dword ptr [esp + 8]
cmp eax, 2
push edi
mov edi, ecx
jne short loc_646a72
mov al, 1
pop edi
ret 0Ch
loc_646a72:
cmp eax, 1
push esi
jne short loc_646aa1
mov esi, dword ptr [esp + 014h]
test esi, esi
je short loc_646aa1
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 9
jne short loc_646aa1
mov al, byte ptr [esi + 040h]
test al, al
je short loc_646aa1
mov al, byte ptr [esi + 0Ch]
test al, al
je short loc_646aa1
pop esi
mov al, 1
pop edi
ret 0Ch
loc_646aa1:
pop esi
mov dword ptr [edi + 010h], 2
xor al, al
pop edi
ret 0Ch
db 090h
.text ends
end
