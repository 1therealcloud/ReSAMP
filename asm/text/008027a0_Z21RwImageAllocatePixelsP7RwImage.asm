.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public _Z21RwImageAllocatePixelsP7RwImage
public loc_8027bc
public loc_802820
public loc_80282e
public loc_802847
.text segment byte public use32 'CODE'
_Z21RwImageAllocatePixelsP7RwImage:
sub esp, 8
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov ecx, dword ptr [esi + 0Ch]
cmp ecx, 4
je short loc_802820
cmp ecx, 8
je short loc_802820
xor ebp, ebp
xor edx, edx
loc_8027bc:
lea eax, [ecx + 7]
mov edi, dword ptr [esi + 8]
sar eax, 3
imul eax, dword ptr [esi + 4]
add eax, 3
push 030018h
and al, 0FCh
imul edi, eax
mov dword ptr [esi + 010h], eax
mov eax, dword ptr ds:[_RwEngineInstance]
lea ebx, [edi + edx*1]
push ebx
call dword ptr [eax + 0134h]
add esp, 8
mov dword ptr [esi + 014h], eax
test eax, eax
jne short loc_80282e
push ebx
push 080000013h
mov dword ptr [esp + 018h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 018h]
mov dword ptr [esp + 01Ch], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_802820:
mov ebp, 1
mov edx, ebp
shl edx, cl
shl edx, 2
jmp short loc_8027bc
loc_80282e:
test ebp, ebp
je short loc_802847
add eax, edi
pop edi
mov dword ptr [esi + 018h], eax
mov eax, dword ptr [esi]
or al, 1
mov dword ptr [esi], eax
mov eax, esi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_802847:
xor eax, eax
pop edi
mov dword ptr [esi + 018h], eax
mov eax, dword ptr [esi]
or al, 1
mov dword ptr [esi], eax
mov eax, esi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h
.text ends
end
