.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CPool_CQuadTreeNode__allocate
public loc_552b57
public loc_552b71
public loc_552bb3
.text segment byte public use32 'CODE'
_CPool_CQuadTreeNode__allocate:
mov edx, dword ptr [ecx + 8]
push esi
xor al, al
push edi
loc_552b57:
mov edi, dword ptr [ecx + 0Ch]
inc edi
mov esi, edi
cmp esi, edx
mov dword ptr [ecx + 0Ch], edi
jne short loc_552b71
test al, al
mov dword ptr [ecx + 0Ch], 0
jne short loc_552bb3
mov al, 1
loc_552b71:
mov esi, dword ptr [ecx + 4]
mov edi, dword ptr [ecx + 0Ch]
test byte ptr [esi + edi*1], 080h
je short loc_552b57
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
mov ecx, dword ptr [ecx]
pop ebx
lea eax, [eax + eax*4]
pop edi
lea eax, [ecx + eax*8]
pop esi
ret
loc_552bb3:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
