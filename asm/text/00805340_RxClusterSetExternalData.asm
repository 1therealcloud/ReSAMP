.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RxHeapFreeP6RxHeapPv:near
extern unk_c9a6b0:byte
public _RxClusterSetExternalData
public loc_805370
.text segment byte public use32 'CODE'
_RxClusterSetExternalData:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_805370
test byte ptr [esi], 2
jne short loc_805370
cmp eax, edi
je short loc_805370
push eax
mov eax, dword ptr ds:[unk_c9a6b0]
push eax
call near ptr _Z10RxHeapFreeP6RxHeapPv
add esp, 8
mov dword ptr [esi + 4], 0
loc_805370:
mov eax, dword ptr [esp + 018h]
mov cx, word ptr [esp + 014h]
or byte ptr [esi], 3
mov dword ptr [esi + 4], edi
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 010h], eax
mov word ptr [esi + 2], cx
mov eax, esi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
