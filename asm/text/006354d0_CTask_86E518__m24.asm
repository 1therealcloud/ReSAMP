.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CTaskSequences15ms_taskSequenceE:byte
public CTask_86E518__m24
public loc_6354e1
public loc_6354f9
public loc_635500
public loc_635525
.text segment byte public use32 'CODE'
CTask_86E518__m24:
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0Ch]
cmp eax, -1
jne short loc_6354e1
xor eax, eax
pop edi
ret 4
loc_6354e1:
mov ecx, dword ptr [edi + 010h]
shl eax, 6
add eax, offset _ZN14CTaskSequences15ms_taskSequenceE
mov ecx, dword ptr [eax + ecx*4 + 010h]
test ecx, ecx
push esi
jne short loc_6354f9
xor esi, esi
jmp short loc_635500
loc_6354f9:
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
mov esi, eax
loc_635500:
cmp dword ptr [edi + 014h], -1
je short loc_635525
test esi, esi
je short loc_635525
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 0113h
jne short loc_635525
mov ecx, dword ptr [edi + 014h]
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 014h], 0FFFFFFFFh
loc_635525:
mov eax, esi
pop esi
pop edi
ret 4
db 090h,090h,090h,090h
.text ends
end
