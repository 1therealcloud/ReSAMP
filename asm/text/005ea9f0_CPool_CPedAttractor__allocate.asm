.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CPool_CPedAttractor__allocate
public loc_5ea9f7
public loc_5eaa11
public loc_5eaa55
.text segment byte public use32 'CODE'
_CPool_CPedAttractor__allocate:
mov edx, dword ptr [ecx + 8]
push esi
xor al, al
push edi
loc_5ea9f7:
mov edi, dword ptr [ecx + 0Ch]
inc edi
mov esi, edi
cmp esi, edx
mov dword ptr [ecx + 0Ch], edi
jne short loc_5eaa11
test al, al
mov dword ptr [ecx + 0Ch], 0
jne short loc_5eaa55
mov al, 1
loc_5eaa11:
mov esi, dword ptr [ecx + 4]
mov edi, dword ptr [ecx + 0Ch]
test byte ptr [esi + edi*1], 080h
je short loc_5ea9f7
push ebx
mov edx, esi
mov eax, edi
mov bl, byte ptr [eax + edx*1]
add eax, edx
and bl, 07Fh
mov byte ptr [eax], bl
mov edx, dword ptr [ecx + 0Ch]
mov eax, dword ptr [ecx + 4]
mov bl, byte ptr [eax + edx*1]
add eax, edx
mov dl, byte ptr [eax]
inc dl
xor dl, bl
and dl, 07Fh
xor bl, dl
mov byte ptr [eax], bl
mov eax, dword ptr [ecx + 0Ch]
mov edx, dword ptr [ecx]
imul eax, eax, 0C4h
pop ebx
pop edi
add eax, edx
pop esi
ret
loc_5eaa55:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
