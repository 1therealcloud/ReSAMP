.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetTimeZoneInformation@4:byte
extern __imp__WideCharToMultiByte@32:byte
extern __lock:near
extern __unlock:near
extern _atol:near
extern _free:near
extern _getenv:near
extern _malloc:near
extern _strcmp:near
extern _strcpy_0:near
extern _strlen:near
extern aTz:byte
extern lpMultiByteStr:byte
extern strncpy:near
extern unk_8e3ae8:byte
extern unk_8e3aec:byte
extern unk_8e3af0:byte
extern unk_8e3b7c:byte
extern unk_8e3b80:byte
extern unk_8e3b8c:byte
extern unk_c9af40:byte
extern unk_c9afb8:byte
extern unk_c9afbc:byte
extern unk_c9affe:byte
extern unk_c9b00c:byte
extern unk_c9b010:byte
extern unk_c9b052:byte
extern unk_c9b060:byte
extern unk_c9b064:byte
extern unk_c9b068:byte
public sub_83537e
public loc_8353e1
public loc_8353ee
public loc_8353fe
public loc_83544d
public loc_83545f
public loc_83546d
public loc_835470
public loc_835488
public loc_83548d
public loc_835493
public loc_8354a8
public loc_8354ad
public loc_8354b3
public loc_8354be
public loc_8354ec
public loc_835502
public loc_835550
public loc_835574
public loc_835580
public loc_8355b1
public loc_8355b8
public loc_8355e3
public loc_8355ea
.text segment byte public use32 'CODE'
sub_83537e:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
push esi
push edi
xor ebx, ebx
push 7
mov dword ptr [ebp - 8], ebx
call near ptr __lock
mov edi, dword ptr ds:[unk_c9af40]
or dword ptr ds:[unk_8e3b8c], 0FFFFFFFFh
or dword ptr ds:[unk_8e3b80], 0FFFFFFFFh
mov dword ptr ds:[unk_c9b064], ebx
mov dword ptr [esp], offset aTz
call near ptr _getenv
mov esi, eax
cmp esi, ebx
pop ecx
je near ptr loc_8354ec
cmp byte ptr [esi], bl
je near ptr loc_8354ec
mov eax, dword ptr ds:[unk_c9b068]
cmp eax, ebx
je short loc_8353fe
push eax
push esi
call near ptr _strcmp
test eax, eax
pop ecx
pop ecx
jne short loc_8353ee
loc_8353e1:
push 7
call near ptr __unlock
pop ecx
jmp near ptr loc_8355ea
loc_8353ee:
mov eax, dword ptr ds:[unk_c9b068]
cmp eax, ebx
je short loc_8353fe
push eax
call near ptr _free
pop ecx
loc_8353fe:
push esi
call near ptr _strlen
inc eax
push eax
call near ptr _malloc
cmp eax, ebx
pop ecx
pop ecx
mov dword ptr ds:[unk_c9b068], eax
je short loc_8353e1
push esi
push eax
call near ptr _strcpy_0
push 7
call near ptr __unlock
push 3
push esi
push dword ptr ds:[lpMultiByteStr]
call near ptr strncpy
mov eax, dword ptr ds:[lpMultiByteStr]
add esi, 3
add esp, 018h
mov byte ptr [eax + 3], bl
cmp byte ptr [esi], 02Dh
jne short loc_83544d
mov dword ptr [ebp - 8], 1
inc esi
loc_83544d:
push esi
call near ptr _atol
imul eax, eax, 0E10h
pop ecx
mov dword ptr ds:[unk_8e3ae8], eax
loc_83545f:
mov al, byte ptr [esi]
cmp al, 02Bh
je short loc_83546d
cmp al, 030h
jl short loc_835470
cmp al, 039h
jg short loc_835470
loc_83546d:
inc esi
jmp short loc_83545f
loc_835470:
cmp byte ptr [esi], 03Ah
jne short loc_8354b3
inc esi
push esi
call near ptr _atol
imul eax, eax, 03Ch
add dword ptr ds:[unk_8e3ae8], eax
pop ecx
jmp short loc_83548d
loc_835488:
cmp al, 039h
jg short loc_835493
inc esi
loc_83548d:
mov al, byte ptr [esi]
cmp al, 030h
jge short loc_835488
loc_835493:
cmp byte ptr [esi], 03Ah
jne short loc_8354b3
inc esi
push esi
call near ptr _atol
add dword ptr ds:[unk_8e3ae8], eax
pop ecx
jmp short loc_8354ad
loc_8354a8:
cmp al, 039h
jg short loc_8354b3
inc esi
loc_8354ad:
mov al, byte ptr [esi]
cmp al, 030h
jge short loc_8354a8
loc_8354b3:
cmp dword ptr [ebp - 8], ebx
je short loc_8354be
neg dword ptr ds:[unk_8e3ae8]
loc_8354be:
movsx eax, byte ptr [esi]
cmp eax, ebx
mov dword ptr ds:[unk_8e3aec], eax
je near ptr loc_8355e3
push 3
push esi
push dword ptr ds:[unk_8e3b7c]
call near ptr strncpy
mov eax, dword ptr ds:[unk_8e3b7c]
add esp, 0Ch
mov byte ptr [eax + 3], bl
jmp near ptr loc_8355ea
loc_8354ec:
mov eax, dword ptr ds:[unk_c9b068]
cmp eax, ebx
je short loc_835502
push eax
call near ptr _free
pop ecx
mov dword ptr ds:[unk_c9b068], ebx
loc_835502:
push 7
call near ptr __unlock
mov dword ptr [esp], offset unk_c9afb8
call dword ptr ds:[__imp__GetTimeZoneInformation@4]
cmp eax, -1
je near ptr loc_8355ea
mov eax, dword ptr ds:[unk_c9afb8]
mov ecx, dword ptr ds:[unk_c9b00c]
imul eax, eax, 03Ch
xor edx, edx
inc edx
cmp word ptr ds:[unk_c9affe], bx
mov dword ptr ds:[unk_c9b064], edx
mov dword ptr ds:[unk_8e3ae8], eax
je short loc_835550
mov esi, ecx
imul esi, esi, 03Ch
add eax, esi
mov dword ptr ds:[unk_8e3ae8], eax
loc_835550:
cmp word ptr ds:[unk_c9b052], bx
je short loc_835574
mov eax, dword ptr ds:[unk_c9b060]
cmp eax, ebx
je short loc_835574
sub eax, ecx
imul eax, eax, 03Ch
mov dword ptr ds:[unk_8e3aec], edx
mov dword ptr ds:[unk_8e3af0], eax
jmp short loc_835580
loc_835574:
mov dword ptr ds:[unk_8e3aec], ebx
mov dword ptr ds:[unk_8e3af0], ebx
loc_835580:
mov esi, dword ptr ds:[__imp__WideCharToMultiByte@32]
lea eax, [ebp - 4]
push eax
push ebx
push 03Fh
push dword ptr ds:[lpMultiByteStr]
push -1
push offset unk_c9afbc
push ebx
push edi
call esi
test eax, eax
je short loc_8355b1
cmp dword ptr [ebp - 4], ebx
jne short loc_8355b1
mov eax, dword ptr ds:[lpMultiByteStr]
mov byte ptr [eax + 03Fh], bl
jmp short loc_8355b8
loc_8355b1:
mov eax, dword ptr ds:[lpMultiByteStr]
mov byte ptr [eax], bl
loc_8355b8:
lea eax, [ebp - 4]
push eax
push ebx
push 03Fh
push dword ptr ds:[unk_8e3b7c]
push -1
push offset unk_c9b010
push ebx
push edi
call esi
test eax, eax
je short loc_8355e3
cmp dword ptr [ebp - 4], ebx
jne short loc_8355e3
mov eax, dword ptr ds:[unk_8e3b7c]
mov byte ptr [eax + 03Fh], bl
jmp short loc_8355ea
loc_8355e3:
mov eax, dword ptr ds:[unk_8e3b7c]
mov byte ptr [eax], bl
loc_8355ea:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
