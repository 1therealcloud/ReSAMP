.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RxHeapFreeP6RxHeapPv:near
extern unk_c9a6b0:byte
public _RxClusterDestroyData
public loc_8054dd
.text segment byte public use32 'CODE'
_RxClusterDestroyData:
push esi
mov esi, dword ptr [esp + 8]
test byte ptr [esi], 2
jne short loc_8054dd
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr ds:[unk_c9a6b0]
push eax
push ecx
call near ptr _Z10RxHeapFreeP6RxHeapPv
add esp, 8
loc_8054dd:
xor eax, eax
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 010h], eax
mov word ptr [esi], ax
pop esi
ret
db 090h,090h,090h
.text ends
end
