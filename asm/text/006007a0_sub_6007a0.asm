.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _rand:near
extern unk_858c7c:byte
public sub_6007a0
public loc_6007d0
public loc_6007dc
public loc_6007e6
public loc_600810
public loc_60082c
public loc_600836
.text segment byte public use32 'CODE'
sub_6007a0:
mov edx, dword ptr [esp + 4]
cmp edx, -1
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
mov word ptr [ebx], 0C8h
push edi
mov esi, ecx
mov dword ptr [ebp], 0FFFFFFFFh
je short loc_6007e6
mov ecx, dword ptr [esi + 030h]
xor eax, eax
test ecx, ecx
jle short loc_6007e6
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6007d0:
cmp edx, dword ptr [esi + eax*4]
je short loc_6007dc
inc eax
cmp eax, ecx
jl short loc_6007d0
jmp short loc_6007e6
loc_6007dc:
mov cx, word ptr [esi + eax*4]
mov word ptr [ebx], cx
mov dword ptr [ebp], eax
loc_6007e6:
cmp word ptr [ebx], 0C8h
jne short loc_600836
call near ptr _rand
mov edx, dword ptr [esi + 030h]
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
xor ecx, ecx
test edx, edx
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [esp + 018h]
jle short loc_600836
lea edi, [esi + 018h]
loc_600810:
fld dword ptr [esp + 018h]
fcomp dword ptr [edi]
fnstsw ax
test ah, 041h
jnp short loc_60082c
inc ecx
add edi, 4
cmp ecx, edx
jl short loc_600810
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
loc_60082c:
mov dx, word ptr [esi + ecx*4]
mov word ptr [ebx], dx
mov dword ptr [ebp], ecx
loc_600836:
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
db 090h,090h,090h
.text ends
end
