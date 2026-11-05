.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __errno:near
extern __lseek:near
extern unk_c9c300:byte
public __ftell_lk
public loc_82611b
public loc_826140
public loc_826172
public loc_82617a
public loc_82617f
public loc_82618d
public loc_82619c
public loc_8261a4
public loc_8261bd
public loc_826202
public loc_82620a
public loc_82620b
public loc_826215
public loc_82623c
public loc_82623f
public loc_826249
public loc_82624e
public loc_826254
public loc_82625c
.text segment byte public use32 'CODE'
__ftell_lk:
push ebp
mov ebp, esp
sub esp, 0Ch
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 8]
mov esi, dword ptr [edi + 010h]
xor ebx, ebx
cmp dword ptr [edi + 4], ebx
mov dword ptr [ebp - 0Ch], esi
jge short loc_82611b
mov dword ptr [edi + 4], ebx
loc_82611b:
push 1
push ebx
push esi
call near ptr __lseek
add esp, 0Ch
cmp eax, ebx
mov dword ptr [ebp - 4], eax
jl short loc_82619c
mov ecx, dword ptr [edi + 0Ch]
test cx, 0108h
jne short loc_826140
sub eax, dword ptr [edi + 4]
jmp near ptr loc_82625c
loc_826140:
mov eax, dword ptr [edi]
mov edx, dword ptr [edi + 8]
mov ebx, eax
sub ebx, edx
test cl, 3
mov dword ptr [ebp - 8], ebx
je short loc_82618d
mov ebx, esi
mov ecx, esi
sar ebx, 5
mov ebx, dword ptr [ebx*4 + unk_c9c300]
and ecx, 01Fh
lea ecx, [ecx + ecx*8]
test byte ptr [ebx + ecx*4 + 4], 080h
je short loc_82617f
mov ecx, edx
cmp ecx, eax
jae short loc_82617f
loc_826172:
cmp byte ptr [ecx], 0Ah
jne short loc_82617a
inc dword ptr [ebp - 8]
loc_82617a:
inc ecx
cmp ecx, dword ptr [edi]
jb short loc_826172
loc_82617f:
cmp dword ptr [ebp - 4], 0
jne short loc_8261a4
mov eax, dword ptr [ebp - 8]
jmp near ptr loc_82625c
loc_82618d:
test cl, cl
js short loc_82617f
call near ptr __errno
mov dword ptr [eax], 016h
loc_82619c:
or eax, 0FFFFFFFFh
jmp near ptr loc_82625c
loc_8261a4:
test byte ptr [edi + 0Ch], 1
je near ptr loc_826254
mov ecx, dword ptr [edi + 4]
test ecx, ecx
jne short loc_8261bd
and dword ptr [ebp - 8], ecx
jmp near ptr loc_826254
loc_8261bd:
sub eax, edx
add eax, ecx
mov dword ptr [ebp + 8], eax
mov eax, esi
sar eax, 5
lea ebx, [eax*4 + unk_c9c300]
mov eax, esi
and eax, 01Fh
lea esi, [eax + eax*8]
mov eax, dword ptr [ebx]
shl esi, 2
test byte ptr [esi + eax*1 + 4], 080h
je short loc_82624e
push 2
push 0
push dword ptr [ebp - 0Ch]
call near ptr __lseek
add esp, 0Ch
cmp eax, dword ptr [ebp - 4]
jne short loc_826215
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [ebp + 8]
add ecx, eax
jmp short loc_82620b
loc_826202:
cmp byte ptr [eax], 0Ah
jne short loc_82620a
inc dword ptr [ebp + 8]
loc_82620a:
inc eax
loc_82620b:
cmp eax, ecx
jb short loc_826202
test byte ptr [edi + 0Dh], 020h
jmp short loc_826249
loc_826215:
push 0
push dword ptr [ebp - 4]
push dword ptr [ebp - 0Ch]
call near ptr __lseek
mov eax, 0200h
add esp, 0Ch
cmp dword ptr [ebp + 8], eax
ja short loc_82623c
mov ecx, dword ptr [edi + 0Ch]
test cl, 8
je short loc_82623c
test ch, 4
je short loc_82623f
loc_82623c:
mov eax, dword ptr [edi + 018h]
loc_82623f:
mov dword ptr [ebp + 8], eax
mov eax, dword ptr [ebx]
test byte ptr [esi + eax*1 + 4], 4
loc_826249:
je short loc_82624e
inc dword ptr [ebp + 8]
loc_82624e:
mov eax, dword ptr [ebp + 8]
sub dword ptr [ebp - 4], eax
loc_826254:
mov eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 4]
add eax, ecx
loc_82625c:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
