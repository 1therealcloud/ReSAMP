.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern sub_4cf510:near
extern sub_4d0c90:near
extern sub_4d0f40:near
public _sub_4CF6C0
public loc_4cf6f6
public loc_4cf704
public loc_4cf70c
public loc_4cf717
public loc_4cf73d
public loc_4cf751
.text segment byte public use32 'CODE'
_sub_4CF6C0:
push ecx
push ebx
push ebp
push esi
push 1
mov esi, ecx
call near ptr sub_4cf510
mov ebp, eax
mov eax, dword ptr [esi + 4]
mov cx, word ptr [eax + 4]
mov dl, cl
shr dl, 3
test dl, 1
je short loc_4cf704
shr cl, 2
test cl, 1
je short loc_4cf6f6
mov cl, byte ptr [eax + 4]
mov eax, dword ptr [eax + 8]
shr cl, 1
mov dword ptr [esp + 0Ch], eax
jmp short loc_4cf70c
loc_4cf6f6:
mov dl, byte ptr [eax + 4]
mov eax, dword ptr [eax + 8]
shr dl, 1
mov dword ptr [esp + 0Ch], eax
jmp short loc_4cf70c
loc_4cf704:
mov dword ptr [esp + 0Ch], 0
loc_4cf70c:
xor ebx, ebx
cmp word ptr [esi + 8], bx
jle short loc_4cf73d
push edi
xor edi, edi
loc_4cf717:
mov ecx, dword ptr [esi + 4]
push ebp
add ecx, edi
call near ptr sub_4d0f40
mov ecx, dword ptr [esi + 4]
push 1
add ecx, edi
call near ptr sub_4d0c90
add ebp, eax
movsx eax, word ptr [esi + 8]
inc ebx
add edi, 0Ch
cmp ebx, eax
jl short loc_4cf717
pop edi
loc_4cf73d:
mov eax, dword ptr [esp + 0Ch]
test eax, eax
pop esi
pop ebp
pop ebx
je short loc_4cf751
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_4cf751:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
