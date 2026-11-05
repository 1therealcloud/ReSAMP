.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___crtInitCritSecAndSpinCount:near
extern __imp__EnterCriticalSection@4:byte
extern __lock:near
extern __unlock:near
extern unk_c9c300:byte
public sub_833d6d
public loc_833dc1
public loc_833dc4
public loc_833dcc
public loc_833ddc
.text segment byte public use32 'CODE'
sub_833d6d:
mov eax, dword ptr [esp + 4]
push ebx
push esi
mov ecx, eax
sar ecx, 5
and eax, 01Fh
push edi
lea ebx, [ecx*4 + unk_c9c300]
mov esi, dword ptr [ebx]
lea edi, [eax + eax*8]
shl edi, 2
add esi, edi
cmp dword ptr [esi + 8], 0
jne short loc_833dcc
push 0Ah
call near ptr __lock
cmp dword ptr [esi + 8], 0
pop ecx
jne short loc_833dc4
lea eax, [esi + 0Ch]
push 0FA0h
push eax
call near ptr ___crtInitCritSecAndSpinCount
test eax, eax
pop ecx
pop ecx
jne short loc_833dc1
push 0Ah
call near ptr __unlock
pop ecx
xor eax, eax
jmp short loc_833ddc
loc_833dc1:
inc dword ptr [esi + 8]
loc_833dc4:
push 0Ah
call near ptr __unlock
pop ecx
loc_833dcc:
mov eax, dword ptr [ebx]
lea eax, [eax + edi*1 + 0Ch]
push eax
call dword ptr ds:[__imp__EnterCriticalSection@4]
xor eax, eax
inc eax
loc_833ddc:
pop edi
pop esi
pop ebx
ret
.text ends
end
