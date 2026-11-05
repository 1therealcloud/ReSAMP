.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CTaskSequences15ms_taskSequenceE:byte
extern _ZN20CTaskComplexSequence5FlushEv:near
public CTask_86E518__m18
public loc_639791
public loc_639798
.text segment byte public use32 'CODE'
CTask_86E518__m18:
mov edx, dword ptr [esp + 8]
push ebx
push esi
mov esi, dword ptr [esp + 014h]
push edi
push esi
mov edi, ecx
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
push edx
mov edx, dword ptr [esp + 018h]
push edx
call dword ptr [eax + 018h]
mov bl, al
test bl, bl
je short loc_639798
test esi, esi
je short loc_639798
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 9
jne short loc_639798
mov al, byte ptr [esi + 040h]
test al, al
je short loc_639798
mov al, byte ptr [esi + 0Ch]
test al, al
je short loc_639798
mov ecx, dword ptr [edi + 0Ch]
shl ecx, 6
add ecx, offset _ZN14CTaskSequences15ms_taskSequenceE
dec dword ptr [ecx + 03Ch]
jne short loc_639791
mov al, byte ptr [ecx + 038h]
test al, al
je short loc_639791
mov byte ptr [ecx + 038h], 0
call near ptr _ZN20CTaskComplexSequence5FlushEv
loc_639791:
mov dword ptr [edi + 0Ch], 0FFFFFFFFh
loc_639798:
pop edi
pop esi
mov al, bl
pop ebx
ret 0Ch
.text ends
end
