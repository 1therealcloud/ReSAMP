.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __NLG_Notify:near
extern __global_unwind2:near
extern __local_unwind2:near
extern __rt_probe_read4@4:near
public _longjmp
public loc_826013
public loc_82603b
public loc_826048
.text segment byte public use32 'CODE'
_longjmp:
mov ebx, dword ptr [esp + 4]
mov ebp, dword ptr [ebx]
mov esi, dword ptr [ebx + 018h]
cmp esi, dword ptr fs:[0]
je short loc_826013
push esi
call near ptr __global_unwind2
add esp, 4
loc_826013:
cmp esi, 0
je short loc_826048
lea eax, [ebx + 020h]
push eax
call near ptr __rt_probe_read4@4
or eax, eax
je short loc_82603b
mov eax, dword ptr [ebx + 020h]
cmp eax, 056433230h
jne short loc_82603b
mov eax, dword ptr [ebx + 024h]
or eax, eax
je short loc_826048
push ebx
call eax
jmp short loc_826048
loc_82603b:
mov eax, dword ptr [ebx + 01Ch]
push eax
push esi
call near ptr __local_unwind2
add esp, 8
loc_826048:
push 0
mov eax, dword ptr [ebx + 014h]
call near ptr __NLG_Notify
mov edx, ebx
mov ebx, dword ptr [edx + 4]
mov edi, dword ptr [edx + 8]
mov esi, dword ptr [edx + 0Ch]
mov eax, dword ptr [esp + 8]
cmp eax, 1
adc eax, 0
mov esp, dword ptr [edx + 010h]
add esp, 4
jmp dword ptr [edx + 014h]
db 0C3h
.text ends
end
