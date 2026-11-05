.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RxHeapAlloc:near
extern _Z10RxHeapFreeP6RxHeapPv:near
extern unk_c9a6b0:byte
public _RxClusterInitializeData
public loc_805436
.text segment byte public use32 'CODE'
_RxClusterInitializeData:
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, ebx
mov eax, dword ptr [esi + 4]
and edi, 0FFFFh
imul edi, ebp
test eax, eax
je short loc_805436
test byte ptr [esi], 2
jne short loc_805436
push eax
mov eax, dword ptr ds:[unk_c9a6b0]
push eax
call near ptr _Z10RxHeapFreeP6RxHeapPv
add esp, 8
loc_805436:
mov ecx, dword ptr ds:[unk_c9a6b0]
push edi
push ecx
call near ptr _RxHeapAlloc
or byte ptr [esi], 1
add esp, 8
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], ebp
mov dword ptr [esi + 010h], 0
mov word ptr [esi + 2], bx
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
