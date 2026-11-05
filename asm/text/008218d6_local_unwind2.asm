.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __NLG_Notify:near
extern __unwind_handler:near
public __local_unwind2
public loc_8218f3
public __NLG_Return2
public loc_821930
.text segment byte public use32 'CODE'
__local_unwind2:
push ebx
push esi
push edi
mov eax, dword ptr [esp + 010h]
push eax
push -2
push offset __unwind_handler
push dword ptr fs:[0]
mov dword ptr fs:[0], esp
loc_8218f3:
mov eax, dword ptr [esp + 020h]
mov ebx, dword ptr [eax + 8]
mov esi, dword ptr [eax + 0Ch]
cmp esi, -1
je short loc_821930
cmp esi, dword ptr [esp + 024h]
je short loc_821930
lea esi, [esi + esi*2]
mov ecx, dword ptr [ebx + esi*4]
mov dword ptr [esp + 8], ecx
mov dword ptr [eax + 0Ch], ecx
cmp dword ptr [ebx + esi*4 + 4], 0
jne short __NLG_Return2
push 0101h
mov eax, dword ptr [ebx + esi*4 + 8]
call near ptr __NLG_Notify
call dword ptr [ebx + esi*4 + 8]
__NLG_Return2:
jmp short loc_8218f3
loc_821930:
pop dword ptr fs:[0]
add esp, 0Ch
pop edi
pop esi
pop ebx
ret
.text ends
end
