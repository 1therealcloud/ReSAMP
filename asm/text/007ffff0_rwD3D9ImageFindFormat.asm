.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwD3D9CheckValidTextureFormat:near
extern colorDepth:byte
public __rwD3D9ImageFindFormat
public loc_800010
public loc_800027
public loc_800030
public loc_80003f
public loc_800047
public loc_80008e
public loc_8000b2
public loc_8000d2
public loc_8000df
public loc_800108
public loc_800115
public loc_800137
public loc_800152
public loc_800162
public loc_800174
public loc_80017a
public loc_800184
public loc_8001a5
public loc_8001b1
public loc_8001ce
.text segment byte public use32 'CODE'
__rwD3D9ImageFindFormat:
sub esp, 0Ch
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
push esi
mov ebp, dword ptr [ebx + 0Ch]
push edi
cmp ebp, 4
je near ptr loc_800115
cmp ebp, 8
je near ptr loc_800115
loc_800010:
mov eax, dword ptr [ebx + 8]
mov esi, dword ptr [ebx + 4]
mov edi, dword ptr [ebx + 014h]
xor ebp, ebp
cmp eax, ebp
mov dword ptr [esp + 020h], ebp
jle near ptr loc_8000df
loc_800027:
xor edx, edx
test esi, esi
jle short loc_800047
lea ecx, [edi + 3]
loc_800030:
mov al, byte ptr [ecx]
cmp al, 0FFh
jae short loc_80003f
cmp al, 0Fh
ja short loc_80008e
mov ebp, 1
loc_80003f:
add ecx, 4
inc edx
cmp edx, esi
jl short loc_800030
loc_800047:
cmp ebp, 8
jae short loc_80008e
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [ebx + 8]
add edi, eax
mov eax, dword ptr [esp + 020h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 020h], eax
jl short loc_800027
test ebp, ebp
je short loc_8000df
cmp dword ptr ds:[colorDepth], 010h
jle short loc_8000d2
push 015h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
neg eax
sbb eax, eax
pop edi
and eax, 0400h
pop esi
pop ebp
add eax, 0100h
pop ebx
add esp, 0Ch
ret
loc_80008e:
cmp dword ptr ds:[colorDepth], 010h
jle short loc_8000b2
push 015h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je short loc_8000b2
pop edi
pop esi
pop ebp
mov eax, 0500h
pop ebx
add esp, 0Ch
ret
loc_8000b2:
push 01Ah
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
neg eax
sbb eax, eax
pop edi
and eax, 0200h
pop esi
pop ebp
add eax, 0100h
pop ebx
add esp, 0Ch
ret
loc_8000d2:
pop edi
pop esi
pop ebp
mov eax, 0100h
pop ebx
add esp, 0Ch
ret
loc_8000df:
cmp dword ptr ds:[colorDepth], 010h
jle short loc_800108
push 016h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
neg eax
sbb eax, eax
pop edi
and eax, 0400h
pop esi
pop ebp
add eax, 0200h
pop ebx
add esp, 0Ch
ret
loc_800108:
pop edi
pop esi
pop ebp
mov eax, 0200h
pop ebx
add esp, 0Ch
ret
loc_800115:
mov eax, dword ptr [ebx + 4]
mov ecx, dword ptr [ebx + 018h]
mov edx, dword ptr [ebx + 8]
mov edi, dword ptr [ebx + 014h]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ecx
xor eax, eax
add ecx, 3
cmp ebp, 4
mov dword ptr [esp + 018h], edx
jne short loc_800152
loc_800137:
cmp byte ptr [ecx], 0FFh
jne short loc_800174
inc eax
add ecx, 4
cmp eax, 010h
jl short loc_800137
pop edi
pop esi
pop ebp
mov eax, 04600h
pop ebx
add esp, 0Ch
ret
loc_800152:
cmp byte ptr [ecx], 0FFh
jne short loc_800174
inc eax
add ecx, 4
cmp eax, 0100h
jl short loc_800152
loc_800162:
cmp ebp, 4
jne short loc_8001ce
pop edi
pop esi
pop ebp
mov eax, 04600h
pop ebx
add esp, 0Ch
ret
loc_800174:
xor esi, esi
test edx, edx
jle short loc_800162
loc_80017a:
xor ecx, ecx
mov eax, edi
cmp dword ptr [esp + 010h], ecx
jle short loc_8001a5
loc_800184:
mov ebx, dword ptr [esp + 014h]
xor edx, edx
mov dl, byte ptr [eax]
cmp byte ptr [ebx + edx*4 + 3], 0FFh
jne short loc_8001b1
mov edx, dword ptr [esp + 010h]
inc eax
inc ecx
cmp ecx, edx
jl short loc_800184
mov edx, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 020h]
loc_8001a5:
mov eax, dword ptr [ebx + 010h]
add edi, eax
inc esi
cmp esi, edx
jl short loc_80017a
jmp short loc_800162
loc_8001b1:
sub ebp, 4
pop edi
neg ebp
sbb ebp, ebp
pop esi
and ebp, 0FFFFE000h
add ebp, 04500h
mov eax, ebp
pop ebp
pop ebx
add esp, 0Ch
ret
loc_8001ce:
pop edi
pop esi
pop ebp
mov eax, 02600h
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
