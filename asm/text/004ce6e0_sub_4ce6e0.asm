.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _85C6CC__constructor:near
extern _85C6CC__destructor:near
extern _ZN12CAnimManager17GetAnimationBlockEPKc:near
extern _ZN27CAnimBlendStaticAssociation4InitEP7RpClumpP19CAnimBlendHierarchy:near
extern _ZdlPv:near
extern _Znwj:near
extern __vector_constructor:near
extern _eh_handler_4ce6e0:near
extern _getIfpAnimationByName:near
public sub_4ce6e0
public loc_4ce716
public loc_4ce71f
public loc_4ce725
public loc_4ce76e
public loc_4ce770
public loc_4ce784
public loc_4ce7bd
public loc_4ce7c7
public loc_4ce7e2
.text segment byte public use32 'CODE'
sub_4ce6e0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4ce6e0
push eax
mov dword ptr fs:[0], esp
push ebx
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 4]
xor ebp, ebp
cmp ecx, ebp
push edi
je short loc_4ce725
mov edx, dword ptr [ecx - 4]
cmp edx, ebp
lea eax, [ecx - 4]
je short loc_4ce716
mov eax, dword ptr [ecx]
push 3
call dword ptr [eax]
jmp short loc_4ce71f
loc_4ce716:
push eax
call near ptr _ZdlPv
add esp, 4
loc_4ce71f:
mov dword ptr [esi + 4], ebp
mov dword ptr [esi + 8], ebp
loc_4ce725:
mov ecx, dword ptr [esp + 020h]
push ecx
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
mov ebx, dword ptr [esp + 030h]
lea edx, [ebx + ebx*4]
mov dword ptr [esi], eax
lea eax, [edx*4 + 4]
push eax
call near ptr _Znwj
add esp, 8
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], ebp
je short loc_4ce76e
push offset _85C6CC__destructor
push offset _85C6CC__constructor
push ebx
lea edi, [eax + 4]
push 014h
push edi
mov dword ptr [eax], ebx
call near ptr __vector_constructor
jmp short loc_4ce770
loc_4ce76e:
xor edi, edi
loc_4ce770:
cmp ebx, ebp
mov dword ptr [esp + 018h], 0FFFFFFFFh
mov dword ptr [esi + 4], edi
mov dword ptr [esi + 8], ebp
jle short loc_4ce7e2
xor edi, edi
loc_4ce784:
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr [ecx + ebp*4]
cmp byte ptr [eax], 0
je short loc_4ce7bd
mov edx, dword ptr [esi]
push edx
push eax
call near ptr _getIfpAnimationByName
mov ecx, dword ptr [esi + 4]
add esp, 8
push eax
mov eax, dword ptr [esp + 028h]
push eax
add ecx, edi
call near ptr _ZN27CAnimBlendStaticAssociation4InitEP7RpClumpP19CAnimBlendHierarchy
mov cx, word ptr [esi + 0Ch]
mov edx, dword ptr [esi + 4]
add cx, bp
mov word ptr [edi + edx*1 + 6], cx
jmp short loc_4ce7c7
loc_4ce7bd:
mov edx, dword ptr [esi + 4]
mov word ptr [edi + edx*1 + 6], 0FFFFh
loc_4ce7c7:
mov eax, dword ptr [esi + 4]
mov cx, word ptr [esi + 010h]
mov word ptr [edi + eax*1 + 8], cx
mov eax, dword ptr [esi + 8]
inc eax
inc ebp
add edi, 014h
cmp ebp, ebx
mov dword ptr [esi + 8], eax
jl short loc_4ce784
loc_4ce7e2:
mov ecx, dword ptr [esp + 010h]
pop edi
mov dword ptr [esi + 8], ebx
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 010h
db 090h,090h,090h,090h,090h,090h
.text ends
end
