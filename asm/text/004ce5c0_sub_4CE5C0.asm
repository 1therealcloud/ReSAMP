.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _85C6CC__constructor:near
extern _85C6CC__destructor:near
extern _ZN12CAnimManager14ms_aAnimationsE:byte
extern _ZN12CAnimManager17GetAnimationBlockEPKc:near
extern _ZN27CAnimBlendStaticAssociation4InitEP7RpClumpP19CAnimBlendHierarchy:near
extern _ZdlPv:near
extern _Znwj:near
extern __vector_constructor:near
extern _eh_handler_4ce5c0:near
public _sub_4CE5C0
public loc_4ce5f6
public loc_4ce5ff
public loc_4ce605
public loc_4ce64e
public loc_4ce650
public loc_4ce670
public loc_4ce6b8
.text segment byte public use32 'CODE'
_sub_4CE5C0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4ce5c0
push eax
mov dword ptr fs:[0], esp
push ebx
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 4]
xor ebx, ebx
cmp ecx, ebx
push edi
je short loc_4ce605
mov edx, dword ptr [ecx - 4]
cmp edx, ebx
lea eax, [ecx - 4]
je short loc_4ce5f6
mov eax, dword ptr [ecx]
push 3
call dword ptr [eax]
jmp short loc_4ce5ff
loc_4ce5f6:
push eax
call near ptr _ZdlPv
add esp, 4
loc_4ce5ff:
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 8], ebx
loc_4ce605:
mov ecx, dword ptr [esp + 020h]
push ecx
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
mov dword ptr [esi], eax
mov ebp, dword ptr [eax + 018h]
lea edx, [ebp + ebp*4]
lea eax, [edx*4 + 4]
push eax
call near ptr _Znwj
add esp, 8
mov dword ptr [esp + 020h], eax
cmp eax, ebx
mov dword ptr [esp + 018h], ebx
je short loc_4ce64e
push offset _85C6CC__destructor
push offset _85C6CC__constructor
push ebp
lea edi, [eax + 4]
push 014h
push edi
mov dword ptr [eax], ebp
call near ptr __vector_constructor
jmp short loc_4ce650
loc_4ce64e:
xor edi, edi
loc_4ce650:
mov ecx, dword ptr [esi]
mov dword ptr [esi + 4], edi
mov dword ptr [esi + 8], ebx
mov eax, dword ptr [ecx + 018h]
xor edi, edi
cmp eax, ebx
mov dword ptr [esp + 018h], 0FFFFFFFFh
jle short loc_4ce6b8
mov ebp, dword ptr [esp + 024h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4ce670:
mov edx, dword ptr [esi]
mov eax, dword ptr [edx + 014h]
add eax, edi
lea eax, [eax + eax*2]
lea ecx, [eax*8 + _ZN12CAnimManager14ms_aAnimationsE]
push ecx
mov ecx, dword ptr [esi + 4]
push ebp
add ecx, ebx
call near ptr _ZN27CAnimBlendStaticAssociation4InitEP7RpClumpP19CAnimBlendHierarchy
mov dx, word ptr [esi + 0Ch]
mov eax, dword ptr [esi + 4]
add dx, di
mov word ptr [ebx + eax*1 + 6], dx
mov ecx, dword ptr [esi + 4]
mov dx, word ptr [esi + 010h]
mov word ptr [ebx + ecx*1 + 8], dx
inc dword ptr [esi + 8]
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 018h]
inc edi
add ebx, 014h
cmp edi, ecx
jl short loc_4ce670
loc_4ce6b8:
mov ecx, dword ptr [esi]
mov edx, dword ptr [ecx + 018h]
mov ecx, dword ptr [esp + 010h]
pop edi
mov dword ptr [esi + 8], edx
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
