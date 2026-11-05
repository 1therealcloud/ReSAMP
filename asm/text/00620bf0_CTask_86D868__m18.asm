.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_86D868__m18
public loc_620c00
public loc_620c14
.text segment byte public use32 'CODE'
CTask_86D868__m18:
push esi
mov esi, ecx
mov al, byte ptr [esi + 0Dh]
test al, al
je short loc_620c00
mov al, 1
pop esi
ret 0Ch
loc_620c00:
mov eax, dword ptr [esp + 0Ch]
cmp eax, 1
je short loc_620c14
cmp eax, 2
je short loc_620c14
xor al, al
pop esi
ret 0Ch
loc_620c14:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push edi
mov edi, dword ptr [esp + 014h]
push edi
push eax
mov eax, dword ptr [esp + 014h]
push eax
call dword ptr [edx + 018h]
pop edi
mov byte ptr [esi + 0Dh], al
pop esi
ret 0Ch
.text ends
end
