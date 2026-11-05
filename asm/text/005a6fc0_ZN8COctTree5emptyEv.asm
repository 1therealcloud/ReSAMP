.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CPoolI8COctTreeS0_E6DeleteEPS0_:near
extern _ZTV8COctTree:byte
extern octTreePool:byte
extern unk_bc12e8:byte
public _ZN8COctTree5emptyEv
public loc_5a6fe0
public loc_5a701e
public loc_5a7023
.text segment byte public use32 'CODE'
_ZN8COctTree5emptyEv:
push ecx
push ebx
push ebp
mov ebp, ecx
xor ebx, ebx
push esi
push edi
mov dword ptr [ebp + 4], ebx
mov dword ptr [ebp + 01Ch], ebx
mov dword ptr [ebp + 020h], ebx
mov dword ptr [ebp + 024h], ebx
lea edi, [ebp + 0Ah]
mov dword ptr [esp + 010h], 8
loc_5a6fe0:
mov ax, word ptr [edi]
cmp ax, bx
jl short loc_5a7023
mov ecx, dword ptr ds:[unk_bc12e8]
movsx eax, ax
cmp byte ptr [ecx + eax*1], 0
js short loc_5a701e
lea edx, [eax + eax*4]
mov eax, dword ptr ds:[octTreePool]
lea esi, [eax + edx*8]
cmp esi, ebx
je short loc_5a701e
mov ecx, esi
mov dword ptr [esi], offset _ZTV8COctTree
call near ptr _ZN8COctTree5emptyEv
push esi
mov ecx, offset octTreePool
call near ptr _ZN5CPoolI8COctTreeS0_E6DeleteEPS0_
loc_5a701e:
mov word ptr [edi], 0FFFFh
loc_5a7023:
mov eax, dword ptr [esp + 010h]
add edi, 2
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_5a6fe0
pop edi
pop esi
mov byte ptr [ebp + 8], bl
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
