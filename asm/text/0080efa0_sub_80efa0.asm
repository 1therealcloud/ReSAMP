.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RxHeapFreeP6RxHeapPv:near
extern unk_c9a6b0:byte
public sub_80efa0
public loc_80effb
public loc_80f02e
public loc_80f03c
public loc_80f049
public loc_80f063
public loc_80f066
.text segment byte public use32 'CODE'
sub_80efa0:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [edx + ecx*4]
cmp eax, -1
je near ptr loc_80f066
mov edx, dword ptr [esp + 4]
push ebx
push esi
lea eax, [eax + eax*4]
mov esi, dword ptr [edx + 8]
mov ebx, 1
lea eax, [esi + eax*8]
mov esi, dword ptr [edx + 010h]
cmp esi, ebx
mov dword ptr [esp + 010h], eax
jle near ptr loc_80f063
push ebp
mov ebp, dword ptr [edx + 014h]
shl ebx, cl
mov ecx, dword ptr [ebp + 0Ch]
test dword ptr [ecx], ebx
jne short loc_80f049
push edi
xor edi, edi
mov di, word ptr [ebp + 2]
lea eax, [edi*8]
sub eax, edi
lea esi, [ebp + eax*4 - 4]
loc_80effb:
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [ecx + edi*4]
xor ecx, ecx
db 085h,0C3h ; test ebx, eax
jne short loc_80f03c
cmp dword ptr [esi + 010h], ecx
je short loc_80f03c
mov eax, dword ptr [esi]
cmp eax, ecx
je short loc_80f02e
test byte ptr [esi - 4], 2
jne short loc_80f02e
mov edx, dword ptr ds:[unk_c9a6b0]
push eax
push edx
call near ptr _Z10RxHeapFreeP6RxHeapPv
mov edx, dword ptr [esp + 01Ch]
add esp, 8
xor ecx, ecx
loc_80f02e:
mov dword ptr [esi - 4], ecx
mov dword ptr [esi], ecx
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 010h], ecx
loc_80f03c:
dec edi
sub esi, 01Ch
cmp edi, ecx
jne short loc_80effb
mov eax, dword ptr [esp + 018h]
pop edi
loc_80f049:
mov ecx, dword ptr [eax + 018h]
mov dword ptr [ebp + 8], ecx
mov ecx, dword ptr [eax + 010h]
mov dword ptr [ebp + 0Ch], ecx
mov ecx, dword ptr [eax + 0Ch]
mov dword ptr [ebp + 010h], ecx
mov dword ptr [edx + 010h], 3
pop ebp
loc_80f063:
pop esi
pop ebx
ret
loc_80f066:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
