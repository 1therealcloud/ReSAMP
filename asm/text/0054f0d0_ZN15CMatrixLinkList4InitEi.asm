.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMatrixLinkC2Ev:near
extern _ZN11CMatrixLinkD2Ev:near
extern _Znwj:near
extern __vector_constructor:near
extern _eh_handler_54f0d0:near
public _ZN15CMatrixLinkList4InitEi
public loc_54f126
public loc_54f170
public loc_54f190
.text segment byte public use32 'CODE'
_ZN15CMatrixLinkList4InitEi:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_54f0d0
push eax
mov dword ptr fs:[0], esp
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 020h]
mov ebx, edi
imul ebx, ebx, 054h
lea eax, [ebx + 4]
push eax
mov esi, ecx
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 020h], eax
xor ebp, ebp
cmp eax, ebp
mov dword ptr [esp + 018h], ebp
je short loc_54f126
push offset _ZN11CMatrixLinkD2Ev
push offset _ZN11CMatrixLinkC2Ev
push edi
lea ebp, [eax + 4]
push 054h
push ebp
mov dword ptr [eax], edi
call near ptr __vector_constructor
loc_54f126:
test edi, edi
lea ecx, [esi + 054h]
mov dword ptr [esi + 050h], ecx
lea ecx, [esi + 01A4h]
mov dword ptr [esi + 01A0h], ecx
lea edx, [esi + 0FCh]
lea eax, [esi + 0A8h]
lea ecx, [esi + 0150h]
mov dword ptr [esi + 01F8h], ebp
mov dword ptr [esi + 0A0h], esi
mov dword ptr [esi + 0F8h], edx
mov dword ptr [esi + 0148h], eax
mov dword ptr [esi + 01F0h], ecx
je short loc_54f190
mov edx, ebx
mov edi, edi
loc_54f170:
mov eax, dword ptr [esi + 01F8h]
mov ebx, dword ptr [ecx + 050h]
sub edx, 054h
add eax, edx
dec edi
mov dword ptr [eax + 050h], ebx
mov ebx, dword ptr [ecx + 050h]
mov dword ptr [ebx + 04Ch], eax
mov dword ptr [eax + 04Ch], ecx
mov dword ptr [ecx + 050h], eax
jne short loc_54f170
loc_54f190:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
