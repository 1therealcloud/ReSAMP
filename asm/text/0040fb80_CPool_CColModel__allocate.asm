.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPool_CColModel__allocate
public loc_40fb87
public loc_40fba1
public loc_40fbe5
.text segment byte public use32 'CODE'
CPool_CColModel__allocate:
mov edx, dword ptr [ecx + 8]
push esi
xor al, al
push edi
loc_40fb87:
mov edi, dword ptr [ecx + 0Ch]
inc edi
mov esi, edi
cmp esi, edx
mov dword ptr [ecx + 0Ch], edi
jne short loc_40fba1
test al, al
mov dword ptr [ecx + 0Ch], 0
jne short loc_40fbe5
mov al, 1
loc_40fba1:
mov esi, dword ptr [ecx + 4]
mov edi, dword ptr [ecx + 0Ch]
test byte ptr [esi + edi*1], 080h
je short loc_40fb87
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
lea eax, [eax + eax*2]
pop ebx
shl eax, 4
pop edi
add eax, edx
pop esi
ret
loc_40fbe5:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
