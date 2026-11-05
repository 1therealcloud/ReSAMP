.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CPool_CDummy__allocate
public loc_532637
public loc_532651
public loc_532692
.text segment byte public use32 'CODE'
_CPool_CDummy__allocate:
mov edx, dword ptr [ecx + 8]
push esi
xor al, al
push edi
loc_532637:
mov edi, dword ptr [ecx + 0Ch]
inc edi
mov esi, edi
cmp esi, edx
mov dword ptr [ecx + 0Ch], edi
jne short loc_532651
test al, al
mov dword ptr [ecx + 0Ch], 0
jne short loc_532692
mov al, 1
loc_532651:
mov esi, dword ptr [ecx + 4]
mov edi, dword ptr [ecx + 0Ch]
test byte ptr [esi + edi*1], 080h
je short loc_532637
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
imul eax, eax, 038h
pop ebx
pop edi
add eax, edx
pop esi
ret
loc_532692:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
