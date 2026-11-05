.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4d0240:near
extern sub_4d0650:near
extern sub_4d41c0:near
public _ZN21CAnimBlendAssociation14SetCurrentTimeEf
public loc_4ceaa4
public loc_4ceac4
public loc_4ceaca
public loc_4ceae7
public loc_4ceaf9
public loc_4ceb0b
public loc_4ceb14
public loc_4ceb2a
public loc_4ceb36
.text segment byte public use32 'CODE'
_ZN21CAnimBlendAssociation14SetCurrentTimeEf:
mov eax, dword ptr [esp + 4]
fld dword ptr [esp + 4]
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 014h]
mov dword ptr [esi + 020h], eax
fcomp dword ptr [ecx + 010h]
push edi
fnstsw ax
test ah, 1
jne short loc_4ceaca
mov dx, word ptr [esi + 02Eh]
shr dx, 1
loc_4ceaa4:
test dl, 1
je short loc_4ceac4
fld dword ptr [esi + 020h]
fsub dword ptr [ecx + 010h]
fstp dword ptr [esi + 020h]
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 010h]
fcomp dword ptr [esi + 020h]
fnstsw ax
test ah, 041h
jnp short loc_4ceaa4
jmp short loc_4ceaca
loc_4ceac4:
mov edx, dword ptr [ecx + 010h]
mov dword ptr [esi + 020h], edx
loc_4ceaca:
push ecx
call near ptr sub_4d41c0
mov eax, dword ptr [esi + 014h]
mov cl, byte ptr [eax + 0Bh]
add esp, 4
xor ebx, ebx
test cl, cl
je short loc_4ceb0b
cmp word ptr [esi + 0Ch], bx
jle short loc_4ceb36
xor edi, edi
loc_4ceae7:
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + edi*1 + 010h]
add ecx, edi
test eax, eax
je short loc_4ceaf9
call near ptr sub_4d0650
loc_4ceaf9:
movsx edx, word ptr [esi + 0Ch]
inc ebx
add edi, 018h
cmp ebx, edx
jl short loc_4ceae7
pop edi
pop esi
pop ebx
ret 4
loc_4ceb0b:
cmp word ptr [esi + 0Ch], 0
jle short loc_4ceb36
xor edi, edi
loc_4ceb14:
mov eax, dword ptr [esi + 010h]
lea ecx, [edi + eax*1]
mov eax, dword ptr [ecx + 010h]
test eax, eax
je short loc_4ceb2a
mov edx, dword ptr [esi + 020h]
push edx
call near ptr sub_4d0240
loc_4ceb2a:
movsx eax, word ptr [esi + 0Ch]
inc ebx
add edi, 018h
cmp ebx, eax
jl short loc_4ceb14
loc_4ceb36:
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h
.text ends
end
