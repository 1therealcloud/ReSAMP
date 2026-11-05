.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strncpy:near
public _Z16GetNameAndDamagePKcPcRb
public loc_5370b0
public loc_5370f9
public loc_53710d
public loc_537135
public loc_537142
.text segment byte public use32 'CODE'
_Z16GetNameAndDamagePKcPcRb:
mov eax, dword ptr [esp + 4]
push esi
mov esi, eax
push edi
lea edx, [esi + 1]
jmp short loc_5370b0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5370b0:
mov cl, byte ptr [esi]
inc esi
test cl, cl
jne short loc_5370b0
sub esi, edx
mov dl, byte ptr [esi + eax*1 - 4]
mov cl, 05Fh
db 03Ah,0D1h ; cmp dl, cl
jne short loc_5370f9
cmp byte ptr [esi + eax*1 - 3], 064h
jne short loc_5370f9
cmp byte ptr [esi + eax*1 - 2], 061h
jne short loc_5370f9
cmp byte ptr [esi + eax*1 - 1], 06Dh
jne short loc_5370f9
mov ecx, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 010h]
lea edx, [esi - 4]
push edx
push eax
push edi
mov byte ptr [ecx], 1
call near ptr strncpy
add esp, 0Ch
mov byte ptr [esi + edi*1 - 4], 0
pop edi
pop esi
ret
loc_5370f9:
cmp byte ptr [esi + eax*1 - 3], cl
jne short loc_537135
mov cl, byte ptr [esi + eax*1 - 2]
cmp cl, 04Ch
je short loc_53710d
cmp cl, 06Ch
jne short loc_537135
loc_53710d:
cmp byte ptr [esi + eax*1 - 1], 030h
jne short loc_537135
mov ecx, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 010h]
lea edx, [esi - 3]
push edx
push eax
push edi
mov byte ptr [ecx], 0
call near ptr strncpy
add esp, 0Ch
mov byte ptr [esi + edi*1 - 3], 0
pop edi
pop esi
ret
loc_537135:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
mov byte ptr [ecx], 0
sub edx, eax
loc_537142:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_537142
pop edi
pop esi
ret
db 090h
.text ends
end
