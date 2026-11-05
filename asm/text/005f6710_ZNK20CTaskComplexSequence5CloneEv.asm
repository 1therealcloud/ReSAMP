.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN5CTasknwEj:near
extern _eh_handler_5f6710:near
public _ZNK20CTaskComplexSequence5CloneEv
public loc_5f674d
public loc_5f6764
public loc_5f6774
public loc_5f677b
.text segment byte public use32 'CODE'
_ZNK20CTaskComplexSequence5CloneEv:
push -1
push offset _eh_handler_5f6710
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
push esi
push edi
push 040h
mov ebp, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 01Ch], ebx
je short loc_5f674d
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov ebx, eax
loc_5f674d:
mov edi, ebx
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
lea esi, [ebp + 010h]
sub edi, ebp
mov dword ptr [esp + 010h], 8
loc_5f6764:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5f6774
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
mov dword ptr [edi + esi*1], eax
jmp short loc_5f677b
loc_5f6774:
mov dword ptr [edi + esi*1], 0
loc_5f677b:
mov eax, dword ptr [esp + 010h]
add esi, 4
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_5f6764
mov ecx, dword ptr [ebp + 030h]
pop edi
mov dword ptr [ebx + 030h], ecx
mov edx, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [esp + 010h]
pop esi
mov dword ptr [ebx + 0Ch], edx
pop ebp
mov eax, ebx
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
