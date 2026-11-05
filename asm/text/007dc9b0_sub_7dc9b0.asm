.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aHist:byte
extern aInvalidNumbe_1:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d3510:near
public sub_7dc9b0
public loc_7dc9d8
public loc_7dca36
public loc_7dca6d
.text segment byte public use32 'CODE'
sub_7dc9b0:
push ebx
mov ebx, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 0Ch]
xor eax, eax
mov ax, word ptr [esi + 0118h]
cmp ebx, eax
jle short loc_7dc9d8
push offset aInvalidNumbe_1
push esi
call near ptr sub_7d3510
add esp, 8
pop esi
pop ebx
ret
loc_7dc9d8:
lea eax, [ebx + ebx*1]
push edi
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 018h], cl
mov byte ptr [esp + 019h], dl
mov ecx, eax
lea edx, [esp + 018h]
push 4
push edx
shr ecx, 8
push esi
mov byte ptr [esp + 026h], cl
mov byte ptr [esp + 027h], al
call near ptr sub_7d2be0
push 4
push offset aHist
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aHist
push esi
call near ptr sub_7d2e30
add esp, 028h
xor edi, edi
test ebx, ebx
jle short loc_7dca6d
push ebp
mov ebp, dword ptr [esp + 018h]
loc_7dca36:
xor eax, eax
lea edx, [esp + 014h]
mov ax, word ptr [ebp + edi*2]
push 2
mov ecx, eax
push edx
shr ecx, 8
push esi
mov byte ptr [esp + 020h], cl
mov byte ptr [esp + 021h], al
call near ptr sub_7d2e30
lea eax, [esp + 020h]
push 2
push eax
push esi
call near ptr sub_7d2be0
add esp, 018h
inc edi
cmp edi, ebx
jl short loc_7dca36
pop ebp
loc_7dca6d:
mov eax, dword ptr [esi + 0110h]
push 4
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 01Ch], cl
mov byte ptr [esp + 01Dh], dl
mov ecx, eax
lea edx, [esp + 01Ch]
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 026h], cl
mov byte ptr [esp + 027h], al
call near ptr sub_7d2be0
add esp, 0Ch
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
