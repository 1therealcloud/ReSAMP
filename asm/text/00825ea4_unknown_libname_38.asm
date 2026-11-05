.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __NLG_Notify:near
extern __global_unwind2:near
extern __local_unwind2:near
public unknown_libname_38
public loc_825ed7
public loc_825f2b
public loc_825f36
public loc_825f3d
public loc_825f44
public loc_825f59
.text segment byte public use32 'CODE'
unknown_libname_38:
push ebp
mov ebp, esp
sub esp, 8
push ebx
push esi
push edi
push ebp
cld
mov ebx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 8]
test dword ptr [eax + 4], 6
jne near ptr loc_825f44
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp + 010h]
mov dword ptr [ebp - 4], eax
lea eax, [ebp - 8]
mov dword ptr [ebx - 4], eax
mov esi, dword ptr [ebx + 0Ch]
mov edi, dword ptr [ebx + 8]
loc_825ed7:
cmp esi, -1
je short loc_825f3d
lea ecx, [esi + esi*2]
cmp dword ptr [edi + ecx*4 + 4], 0
je short loc_825f2b
push esi
push ebp
lea ebp, [ebx + 010h]
call dword ptr [edi + ecx*4 + 4]
pop ebp
pop esi
mov ebx, dword ptr [ebp + 0Ch]
or eax, eax
je short loc_825f2b
js short loc_825f36
mov edi, dword ptr [ebx + 8]
push ebx
call near ptr __global_unwind2
add esp, 4
lea ebp, [ebx + 010h]
push esi
push ebx
call near ptr __local_unwind2
add esp, 8
lea ecx, [esi + esi*2]
push 1
mov eax, dword ptr [edi + ecx*4 + 8]
call near ptr __NLG_Notify
mov eax, dword ptr [edi + ecx*4]
mov dword ptr [ebx + 0Ch], eax
call dword ptr [edi + ecx*4 + 8]
loc_825f2b:
mov edi, dword ptr [ebx + 8]
lea ecx, [esi + esi*2]
mov esi, dword ptr [edi + ecx*4]
jmp short loc_825ed7
loc_825f36:
mov eax, 0
jmp short loc_825f59
loc_825f3d:
mov eax, 1
jmp short loc_825f59
loc_825f44:
push ebp
lea ebp, [ebx + 010h]
push -1
push ebx
call near ptr __local_unwind2
add esp, 8
pop ebp
mov eax, 1
loc_825f59:
pop ebp
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
.text ends
end
