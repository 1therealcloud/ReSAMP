.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7dec70:near
public sub_7d3010
public loc_7d306c
public loc_7d3075
public loc_7d308d
public loc_7d309d
public loc_7d30a0
public loc_7d30a4
public loc_7d30c9
public loc_7d30df
public loc_7d3126
public loc_7d314f
public loc_7d3169
public loc_7d3172
public loc_7d31b0
public loc_7d3213
public loc_7d3223
public loc_7d323b
public loc_7d325b
public loc_7d3264
public loc_7d32a1
public loc_7d32b1
public loc_7d32cc
public loc_7d32e5
public loc_7d32ec
public loc_7d3311
public loc_7d333a
public loc_7d3357
public loc_7d337b
public loc_7d3395
public loc_7d339e
public loc_7d33b3
public loc_7d33bd
.text segment byte public use32 'CODE'
sub_7d3010:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
xor ebx, ebx
cmp edi, ebx
je near ptr loc_7d33bd
mov esi, dword ptr [esp + 018h]
cmp esi, ebx
je near ptr loc_7d33bd
mov eax, dword ptr [esi + 0B8h]
mov ebp, dword ptr [esp + 01Ch]
and eax, ebp
test ah, 040h
je short loc_7d30a4
mov ecx, dword ptr [esp + 020h]
cmp ecx, -1
je short loc_7d306c
mov eax, dword ptr [esi + 038h]
cmp eax, ebx
je short loc_7d30a4
mov ebp, ecx
shl ebp, 4
mov eax, dword ptr [eax + ebp*1 + 4]
cmp eax, ebx
je short loc_7d30a0
push eax
push edi
call near ptr sub_7dec70
mov ecx, dword ptr [esi + 038h]
mov dword ptr [ecx + ebp*1 + 4], ebx
jmp short loc_7d309d
loc_7d306c:
mov eax, dword ptr [esi + 030h]
xor ebp, ebp
cmp eax, ebx
jle short loc_7d308d
loc_7d3075:
push ebp
push 04000h
push esi
push edi
call near ptr sub_7d3010
mov eax, dword ptr [esi + 030h]
add esp, 010h
inc ebp
cmp ebp, eax
jl short loc_7d3075
loc_7d308d:
mov edx, dword ptr [esi + 038h]
push edx
push edi
call near ptr sub_7dec70
mov dword ptr [esi + 038h], ebx
mov dword ptr [esi + 030h], ebx
loc_7d309d:
add esp, 8
loc_7d30a0:
mov ebp, dword ptr [esp + 01Ch]
loc_7d30a4:
mov eax, dword ptr [esi + 0B8h]
and eax, ebp
test ah, 020h
je short loc_7d30c9
mov ecx, dword ptr [esi + 04Ch]
push ecx
push edi
call near ptr sub_7dec70
mov eax, dword ptr [esi + 8]
add esp, 8
and al, 0EFh
mov dword ptr [esi + 04Ch], ebx
mov dword ptr [esi + 8], eax
loc_7d30c9:
mov eax, dword ptr [esi + 0B8h]
and eax, ebp
test ah, 1
je short loc_7d30df
mov ecx, dword ptr [esi + 8]
and ch, 0BFh
mov dword ptr [esi + 8], ecx
loc_7d30df:
test al, al
jns near ptr loc_7d3172
mov edx, dword ptr [esi + 0A0h]
push edx
push edi
call near ptr sub_7dec70
mov eax, dword ptr [esi + 0ACh]
push eax
push edi
call near ptr sub_7dec70
mov eax, dword ptr [esi + 0B0h]
add esp, 010h
cmp eax, ebx
mov dword ptr [esi + 0A0h], ebx
mov dword ptr [esi + 0ACh], ebx
je short loc_7d3169
mov al, byte ptr [esi + 0B5h]
xor ebp, ebp
db 03Ah,0C3h ; cmp al, bl
jbe short loc_7d314f
loc_7d3126:
mov ecx, dword ptr [esi + 0B0h]
mov edx, dword ptr [ecx + ebp*4]
push edx
push edi
call near ptr sub_7dec70
mov eax, dword ptr [esi + 0B0h]
xor ecx, ecx
add esp, 8
mov dword ptr [eax + ebp*4], ebx
mov cl, byte ptr [esi + 0B5h]
inc ebp
cmp ebp, ecx
jl short loc_7d3126
loc_7d314f:
mov edx, dword ptr [esi + 0B0h]
push edx
push edi
call near ptr sub_7dec70
mov ebp, dword ptr [esp + 024h]
add esp, 8
mov dword ptr [esi + 0B0h], ebx
loc_7d3169:
mov eax, dword ptr [esi + 8]
and ah, 0FBh
mov dword ptr [esi + 8], eax
loc_7d3172:
mov eax, dword ptr [esi + 0B8h]
and eax, ebp
test al, 010h
je short loc_7d31b0
mov ecx, dword ptr [esi + 0C4h]
push ecx
push edi
call near ptr sub_7dec70
mov edx, dword ptr [esi + 0C8h]
push edx
push edi
call near ptr sub_7dec70
mov eax, dword ptr [esi + 8]
add esp, 010h
and ah, 0EFh
mov dword ptr [esi + 0C4h], ebx
mov dword ptr [esi + 0C8h], ebx
mov dword ptr [esi + 8], eax
loc_7d31b0:
mov eax, dword ptr [esi + 0B8h]
and eax, ebp
test al, 020h
je near ptr loc_7d3264
mov ecx, dword ptr [esp + 020h]
cmp ecx, -1
je short loc_7d3213
mov eax, dword ptr [esi + 0D4h]
cmp eax, ebx
je near ptr loc_7d3264
mov ebp, ecx
shl ebp, 4
mov ecx, dword ptr [eax + ebp*1]
push ecx
push edi
call near ptr sub_7dec70
mov edx, dword ptr [esi + 0D4h]
mov eax, dword ptr [edx + ebp*1 + 8]
push eax
push edi
call near ptr sub_7dec70
mov ecx, dword ptr [esi + 0D4h]
add esp, 010h
mov dword ptr [ecx + ebp*1], ebx
mov edx, dword ptr [esi + 0D4h]
mov dword ptr [edx + ebp*1 + 8], ebx
mov ebp, dword ptr [esp + 01Ch]
jmp short loc_7d3264
loc_7d3213:
mov eax, dword ptr [esi + 0D8h]
cmp eax, ebx
je short loc_7d325b
xor ebp, ebp
cmp eax, ebx
jle short loc_7d323b
loc_7d3223:
push ebp
push 020h
push esi
push edi
call near ptr sub_7d3010
mov eax, dword ptr [esi + 0D8h]
add esp, 010h
inc ebp
cmp ebp, eax
jl short loc_7d3223
loc_7d323b:
mov eax, dword ptr [esi + 0D4h]
push eax
push edi
call near ptr sub_7dec70
mov ebp, dword ptr [esp + 024h]
add esp, 8
mov dword ptr [esi + 0D4h], ebx
mov dword ptr [esi + 0D8h], ebx
loc_7d325b:
mov eax, dword ptr [esi + 8]
and ah, 0DFh
mov dword ptr [esi + 8], eax
loc_7d3264:
mov ecx, dword ptr [esi + 0B8h]
and ecx, ebp
test ch, 2
je short loc_7d32ec
mov ecx, dword ptr [esp + 020h]
cmp ecx, -1
je short loc_7d32a1
mov eax, dword ptr [esi + 0BCh]
cmp eax, ebx
je short loc_7d32ec
lea ebp, [ecx + ecx*4]
shl ebp, 2
mov edx, dword ptr [eax + ebp*1 + 8]
push edx
push edi
call near ptr sub_7dec70
mov eax, dword ptr [esi + 0BCh]
mov dword ptr [eax + ebp*1 + 8], ebx
jmp short loc_7d32e5
loc_7d32a1:
mov eax, dword ptr [esi + 0C0h]
cmp eax, ebx
je short loc_7d32ec
xor ebp, ebp
cmp eax, ebx
jle short loc_7d32cc
loc_7d32b1:
push ebp
push 0200h
push esi
push edi
call near ptr sub_7d3010
mov eax, dword ptr [esi + 0C0h]
add esp, 010h
inc ebp
cmp ebp, eax
jl short loc_7d32b1
loc_7d32cc:
mov ecx, dword ptr [esi + 0BCh]
push ecx
push edi
call near ptr sub_7dec70
mov dword ptr [esi + 0BCh], ebx
mov dword ptr [esi + 0C0h], ebx
loc_7d32e5:
mov ebp, dword ptr [esp + 024h]
add esp, 8
loc_7d32ec:
mov edx, dword ptr [esi + 0B8h]
and edx, ebp
test dl, 8
je short loc_7d3311
mov eax, dword ptr [esi + 07Ch]
push eax
push edi
call near ptr sub_7dec70
mov eax, dword ptr [esi + 8]
add esp, 8
and al, 0BFh
mov dword ptr [esi + 07Ch], ebx
mov dword ptr [esi + 8], eax
loc_7d3311:
mov ecx, dword ptr [esi + 0B8h]
and ecx, ebp
test ch, 010h
je short loc_7d333a
mov edx, dword ptr [esi + 010h]
push edx
push edi
call near ptr sub_7dec70
mov eax, dword ptr [esi + 8]
add esp, 8
and al, 0F7h
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 8], eax
mov word ptr [esi + 014h], bx
loc_7d333a:
mov eax, dword ptr [esi + 0B8h]
and eax, ebp
test al, 040h
je short loc_7d339e
cmp dword ptr [esi + 0F8h], ebx
je short loc_7d3395
mov eax, dword ptr [esi + 4]
xor ebp, ebp
cmp eax, ebx
jle short loc_7d337b
loc_7d3357:
mov ecx, dword ptr [esi + 0F8h]
mov edx, dword ptr [ecx + ebp*4]
push edx
push edi
call near ptr sub_7dec70
mov eax, dword ptr [esi + 0F8h]
add esp, 8
mov dword ptr [eax + ebp*4], ebx
mov eax, dword ptr [esi + 4]
inc ebp
cmp ebp, eax
jl short loc_7d3357
loc_7d337b:
mov ecx, dword ptr [esi + 0F8h]
push ecx
push edi
call near ptr sub_7dec70
mov ebp, dword ptr [esp + 024h]
add esp, 8
mov dword ptr [esi + 0F8h], ebx
loc_7d3395:
mov eax, dword ptr [esi + 8]
and ah, 07Fh
mov dword ptr [esi + 8], eax
loc_7d339e:
mov eax, dword ptr [esp + 020h]
cmp eax, -1
mov eax, dword ptr [esi + 0B8h]
je short loc_7d33b3
and ebp, 0FFFFBDDFh
loc_7d33b3:
not ebp
and eax, ebp
mov dword ptr [esi + 0B8h], eax
loc_7d33bd:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
