.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RxHeapRealloc:near
extern unk_c9a6b0:byte
public _RxClusterResizeData
public loc_8054b1
.text segment byte public use32 'CODE'
_RxClusterResizeData:
push esi
mov esi, dword ptr [esp + 8]
xor eax, eax
push edi
mov ax, word ptr [esi + 2]
mov edi, dword ptr [esp + 010h]
imul eax, edi
mov ecx, dword ptr ds:[unk_c9a6b0]
push 1
push eax
mov eax, dword ptr [esi + 4]
push eax
push ecx
call near ptr _RxHeapRealloc
or byte ptr [esi], 1
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], eax
mov eax, dword ptr [esi + 010h]
add esp, 010h
cmp eax, edi
mov dword ptr [esi + 0Ch], edi
mov eax, esi
jbe short loc_8054b1
mov dword ptr [esi + 010h], edi
loc_8054b1:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
