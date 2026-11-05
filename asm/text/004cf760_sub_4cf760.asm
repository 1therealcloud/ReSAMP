.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern sub_4cf510:near
extern sub_4d0c90:near
extern sub_4d12a0:near
public sub_4cf760
public loc_4cf796
public loc_4cf7a4
public loc_4cf7ac
public loc_4cf7b7
public loc_4cf7dd
public loc_4cf7ee
.text segment byte public use32 'CODE'
sub_4cf760:
push ecx
push ebx
push ebp
push esi
push 1
mov esi, ecx
call near ptr sub_4cf510
mov ebx, eax
mov eax, dword ptr [esi + 4]
mov cx, word ptr [eax + 4]
mov dl, cl
shr dl, 3
test dl, 1
je short loc_4cf7a4
shr cl, 2
test cl, 1
je short loc_4cf796
mov cl, byte ptr [eax + 4]
mov eax, dword ptr [eax + 8]
shr cl, 1
mov dword ptr [esp + 0Ch], eax
jmp short loc_4cf7ac
loc_4cf796:
mov dl, byte ptr [eax + 4]
mov eax, dword ptr [eax + 8]
shr dl, 1
mov dword ptr [esp + 0Ch], eax
jmp short loc_4cf7ac
loc_4cf7a4:
mov dword ptr [esp + 0Ch], 0
loc_4cf7ac:
xor ebp, ebp
cmp word ptr [esi + 8], bp
jle short loc_4cf7dd
push edi
xor edi, edi
loc_4cf7b7:
mov ecx, dword ptr [esi + 4]
push ebx
add ecx, edi
call near ptr sub_4d12a0
mov ecx, dword ptr [esi + 4]
push 1
add ecx, edi
call near ptr sub_4d0c90
add ebx, eax
movsx eax, word ptr [esi + 8]
inc ebp
add edi, 0Ch
cmp ebp, eax
jl short loc_4cf7b7
pop edi
loc_4cf7dd:
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short loc_4cf7ee
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_4cf7ee:
mov byte ptr [esi + 0Ah], 1
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
