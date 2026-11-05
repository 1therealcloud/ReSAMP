.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___crtInitCritSecAndSpinCount:near
extern __imp__EnterCriticalSection@4:byte
extern __imp__LeaveCriticalSection@4:byte
extern __lock:near
extern __mtinitlocknum:near
extern __unlock:near
extern _malloc:near
extern sub_833d6d:near
extern unk_c9c2fc:byte
extern unk_c9c300:byte
extern unk_c9c400:byte
public sub_833e02
public loc_833e32
public loc_833e44
public loc_833e75
public loc_833e7d
public loc_833e98
public loc_833ea2
public loc_833ea8
public loc_833ec4
public loc_833edf
public loc_833ee9
public loc_833f11
public loc_833f27
public loc_833f3b
public loc_833f3e
public loc_833f49
.text segment byte public use32 'CODE'
sub_833e02:
push ecx
push ecx
push ebp
push 0Bh
or ebp, 0FFFFFFFFh
call near ptr __mtinitlocknum
test eax, eax
pop ecx
je near ptr loc_833f49
push ebx
push esi
push edi
push 0Bh
call near ptr __lock
xor ebx, ebx
pop ecx
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], ebx
mov edi, offset unk_c9c300
loc_833e32:
mov esi, dword ptr [edi]
test esi, esi
je near ptr loc_833ee9
lea eax, [esi + 0480h]
jmp short loc_833ea2
loc_833e44:
test byte ptr [esi + 4], 1
jne short loc_833e98
cmp dword ptr [esi + 8], 0
jne short loc_833e7d
push 0Ah
call near ptr __lock
cmp dword ptr [esi + 8], 0
pop ecx
jne short loc_833e75
lea eax, [esi + 0Ch]
push 0FA0h
push eax
call near ptr ___crtInitCritSecAndSpinCount
test eax, eax
pop ecx
pop ecx
je short loc_833edf
inc dword ptr [esi + 8]
loc_833e75:
push 0Ah
call near ptr __unlock
pop ecx
loc_833e7d:
lea ebx, [esi + 0Ch]
push ebx
call dword ptr ds:[__imp__EnterCriticalSection@4]
test byte ptr [esi + 4], 1
je short loc_833ea8
push ebx
call dword ptr ds:[__imp__LeaveCriticalSection@4]
mov ebx, dword ptr [esp + 010h]
loc_833e98:
mov eax, dword ptr [edi]
add esi, 024h
add eax, 0480h
loc_833ea2:
cmp esi, eax
jb short loc_833e44
jmp short loc_833ec4
loc_833ea8:
or dword ptr [esi], 0FFFFFFFFh
mov eax, esi
sub eax, dword ptr [edi]
push 024h
cdq
pop ecx
idiv ecx
mov ebp, eax
add ebp, dword ptr [esp + 014h]
cmp ebp, -1
jne short loc_833f3e
mov ebx, dword ptr [esp + 010h]
loc_833ec4:
add dword ptr [esp + 014h], 020h
inc ebx
add edi, 4
cmp edi, offset unk_c9c400
mov dword ptr [esp + 010h], ebx
jl near ptr loc_833e32
jmp short loc_833f3e
loc_833edf:
push 0Ah
call near ptr __unlock
pop ecx
jmp short loc_833f3b
loc_833ee9:
mov esi, 0480h
push esi
call near ptr _malloc
test eax, eax
pop ecx
je short loc_833f3e
add dword ptr ds:[unk_c9c2fc], 020h
lea ecx, [ebx*4 + unk_c9c300]
mov dword ptr [ecx], eax
lea edx, [eax + 0480h]
jmp short loc_833f27
loc_833f11:
and byte ptr [eax + 4], 0
or dword ptr [eax], 0FFFFFFFFh
and dword ptr [eax + 8], 0
mov byte ptr [eax + 5], 0Ah
mov edx, dword ptr [ecx]
add eax, 024h
add edx, esi
loc_833f27:
cmp eax, edx
jb short loc_833f11
shl ebx, 5
mov ebp, ebx
push ebp
call near ptr sub_833d6d
test eax, eax
pop ecx
jne short loc_833f3e
loc_833f3b:
or ebp, 0FFFFFFFFh
loc_833f3e:
push 0Bh
call near ptr __unlock
pop ecx
pop edi
pop esi
pop ebx
loc_833f49:
mov eax, ebp
pop ebp
pop ecx
pop ecx
ret
.text ends
end
