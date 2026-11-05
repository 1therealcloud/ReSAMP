.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?do_barray_io@D3DX@@YGXPAUjpeg_common_struct@1@PAUjvirt_barray_control@1@H@Z:near
extern ?jzero_far@D3DX@@YGXPAXI@Z:near
public ?access_virt_barray@D3DX@@YGPAPAY0EA@FPAUjpeg_common_struct@1@PAUjvirt_barray_control@1@IIH@Z
public loc_5cf458
public loc_5cf46b
public loc_5cf47b
public loc_5cf495
public loc_5cf4ab
public loc_5cf4b5
public loc_5cf4c0
public loc_5cf4c3
public loc_5cf4ce
public loc_5cf4f6
public loc_5cf4fa
public loc_5cf505
public loc_5cf520
public loc_5cf534
public loc_5cf53c
public loc_5cf540
public loc_5cf553
.text segment byte public use32 'CODE'
?access_virt_barray@D3DX@@YGPAPAY0EA@FPAUjpeg_common_struct@1@PAUjvirt_barray_control@1@IIH@Z:
mov eax, dword ptr [esp + 010h]
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 014h]
mov ecx, dword ptr [esi + 4]
push edi
mov edi, dword ptr [esp + 01Ch]
lea ebx, [edi + eax*1]
cmp ebx, ecx
ja short loc_5cf458
cmp eax, dword ptr [esi + 0Ch]
ja short loc_5cf458
cmp dword ptr [esi], 0
jne short loc_5cf46b
loc_5cf458:
mov eax, dword ptr [ebp]
mov dword ptr [eax + 014h], 016h
mov ecx, dword ptr [ebp]
push ebp
call dword ptr [ecx]
add esp, 4
loc_5cf46b:
mov eax, dword ptr [esi + 018h]
cmp edi, eax
jb short loc_5cf47b
mov edx, dword ptr [esi + 010h]
add edx, eax
cmp ebx, edx
jbe short loc_5cf4ce
loc_5cf47b:
mov al, byte ptr [esi + 022h]
test al, al
jne short loc_5cf495
mov eax, dword ptr [ebp]
mov dword ptr [eax + 014h], 045h
mov ecx, dword ptr [ebp]
push ebp
call dword ptr [ecx]
add esp, 4
loc_5cf495:
mov al, byte ptr [esi + 021h]
test al, al
je short loc_5cf4ab
push 1
push ebp
call near ptr ?do_barray_io@D3DX@@YGXPAUjpeg_common_struct@1@PAUjvirt_barray_control@1@H@Z
add esp, 8
mov byte ptr [esi + 021h], 0
loc_5cf4ab:
cmp edi, dword ptr [esi + 018h]
jbe short loc_5cf4b5
mov dword ptr [esi + 018h], edi
jmp short loc_5cf4c3
loc_5cf4b5:
mov ecx, dword ptr [esi + 010h]
mov eax, ebx
sub eax, ecx
jns short loc_5cf4c0
xor eax, eax
loc_5cf4c0:
mov dword ptr [esi + 018h], eax
loc_5cf4c3:
push 0
push ebp
call near ptr ?do_barray_io@D3DX@@YGXPAUjpeg_common_struct@1@PAUjvirt_barray_control@1@H@Z
add esp, 8
loc_5cf4ce:
mov edi, dword ptr [esi + 01Ch]
cmp edi, ebx
jae short loc_5cf534
cmp edi, dword ptr [esp + 01Ch]
jae short loc_5cf4fa
mov al, byte ptr [esp + 024h]
test al, al
je short loc_5cf4f6
mov edx, dword ptr [ebp]
mov dword ptr [edx + 014h], 016h
mov eax, dword ptr [ebp]
push ebp
call dword ptr [eax]
add esp, 4
loc_5cf4f6:
mov edi, dword ptr [esp + 01Ch]
loc_5cf4fa:
mov al, byte ptr [esp + 024h]
test al, al
je short loc_5cf505
mov dword ptr [esi + 01Ch], ebx
loc_5cf505:
mov cl, byte ptr [esi + 020h]
test cl, cl
je short loc_5cf553
mov eax, dword ptr [esi + 018h]
mov ebp, dword ptr [esi + 8]
sub edi, eax
sub ebx, eax
shl ebp, 7
cmp edi, ebx
jae short loc_5cf534
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5cf520:
mov ecx, dword ptr [esi]
mov edx, dword ptr [ecx + edi*4]
push ebp
push edx
call near ptr ?jzero_far@D3DX@@YGXPAXI@Z
add esp, 8
inc edi
cmp edi, ebx
jb short loc_5cf520
loc_5cf534:
mov al, byte ptr [esp + 024h]
test al, al
je short loc_5cf540
loc_5cf53c:
mov byte ptr [esi + 021h], 1
loc_5cf540:
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [esi]
mov eax, dword ptr [esp + 01Ch]
pop edi
pop esi
sub eax, ecx
pop ebp
lea eax, [edx + eax*4]
pop ebx
ret
loc_5cf553:
test al, al
jne short loc_5cf53c
mov eax, dword ptr [ebp]
mov dword ptr [eax + 014h], 016h
mov ecx, dword ptr [ebp]
push ebp
call dword ptr [ecx]
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [esi]
mov eax, dword ptr [esp + 020h]
add esp, 4
pop edi
pop esi
sub eax, ecx
pop ebp
lea eax, [edx + eax*4]
pop ebx
ret
db 090h,090h,090h
.text ends
end
