.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__VirtualAlloc@16:byte
public ___sbh_alloc_new_group
public loc_82c9ad
public loc_82c9b0
public loc_82c9c9
public loc_82c9fc
public loc_82ca14
public loc_82ca4c
public loc_82ca89
public loc_82ca99
.text segment byte public use32 'CODE'
___sbh_alloc_new_group:
push ebp
mov ebp, esp
push ecx
push ecx
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ecx + 8]
push ebx
push esi
mov esi, dword ptr [ecx + 010h]
push edi
xor ebx, ebx
jmp short loc_82c9b0
loc_82c9ad:
shl eax, 1
inc ebx
loc_82c9b0:
test eax, eax
jge short loc_82c9ad
mov eax, ebx
imul eax, eax, 0204h
lea eax, [eax + esi*1 + 0144h]
push 03Fh
mov dword ptr [ebp - 8], eax
pop edx
loc_82c9c9:
mov dword ptr [eax + 8], eax
mov dword ptr [eax + 4], eax
add eax, 8
dec edx
jne short loc_82c9c9
push 4
mov edi, ebx
push 01000h
shl edi, 0Fh
add edi, dword ptr [ecx + 0Ch]
push 08000h
push edi
call dword ptr ds:[__imp__VirtualAlloc@16]
test eax, eax
jne short loc_82c9fc
or eax, 0FFFFFFFFh
jmp near ptr loc_82ca99
loc_82c9fc:
lea edx, [edi + 07000h]
cmp edi, edx
mov dword ptr [ebp - 4], edx
ja short loc_82ca4c
mov ecx, edx
sub ecx, edi
shr ecx, 0Ch
lea eax, [edi + 010h]
inc ecx
loc_82ca14:
or dword ptr [eax - 8], 0FFFFFFFFh
or dword ptr [eax + 0FECh], 0FFFFFFFFh
lea edx, [eax + 0FFCh]
mov dword ptr [eax], edx
lea edx, [eax - 01004h]
mov dword ptr [eax - 4], 0FF0h
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 0FE8h], 0FF0h
add eax, 01000h
dec ecx
jne short loc_82ca14
mov edx, dword ptr [ebp - 4]
loc_82ca4c:
mov eax, dword ptr [ebp - 8]
add eax, 01F8h
lea ecx, [edi + 0Ch]
mov dword ptr [eax + 4], ecx
mov dword ptr [ecx + 8], eax
lea ecx, [edx + 0Ch]
mov dword ptr [eax + 8], ecx
mov dword ptr [ecx + 4], eax
and dword ptr [esi + ebx*4 + 044h], 0
xor edi, edi
inc edi
mov dword ptr [esi + ebx*4 + 0C4h], edi
mov al, byte ptr [esi + 043h]
mov cl, al
inc cl
test al, al
mov eax, dword ptr [ebp + 8]
mov byte ptr [esi + 043h], cl
jne short loc_82ca89
or dword ptr [eax + 4], edi
loc_82ca89:
mov edx, 080000000h
mov ecx, ebx
shr edx, cl
not edx
and dword ptr [eax + 8], edx
mov eax, ebx
loc_82ca99:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
