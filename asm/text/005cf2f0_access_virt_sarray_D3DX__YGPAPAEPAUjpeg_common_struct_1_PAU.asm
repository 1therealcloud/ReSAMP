.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?do_sarray_io@D3DX@@YGXPAUjpeg_common_struct@1@PAUjvirt_sarray_control@1@H@Z:near
extern ?jzero_far@D3DX@@YGXPAXI@Z:near
public ?access_virt_sarray@D3DX@@YGPAPAEPAUjpeg_common_struct@1@PAUjvirt_sarray_control@1@IIH@Z
public loc_5cf318
public loc_5cf329
public loc_5cf339
public loc_5cf351
public loc_5cf367
public loc_5cf371
public loc_5cf37c
public loc_5cf37f
public loc_5cf38a
public loc_5cf3b0
public loc_5cf3b4
public loc_5cf3bf
public loc_5cf3d4
public loc_5cf3e8
public loc_5cf3f0
public loc_5cf3f4
public loc_5cf407
.text segment byte public use32 'CODE'
?access_virt_sarray@D3DX@@YGPAPAEPAUjpeg_common_struct@1@PAUjvirt_sarray_control@1@IIH@Z:
mov eax, dword ptr [esp + 010h]
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
mov esi, dword ptr [esp + 014h]
mov ecx, dword ptr [esi + 4]
push edi
mov edi, dword ptr [esp + 01Ch]
lea ebp, [edi + eax*1]
cmp ebp, ecx
ja short loc_5cf318
cmp eax, dword ptr [esi + 0Ch]
ja short loc_5cf318
cmp dword ptr [esi], 0
jne short loc_5cf329
loc_5cf318:
mov eax, dword ptr [ebx]
mov dword ptr [eax + 014h], 016h
mov ecx, dword ptr [ebx]
push ebx
call dword ptr [ecx]
add esp, 4
loc_5cf329:
mov eax, dword ptr [esi + 018h]
cmp edi, eax
jb short loc_5cf339
mov edx, dword ptr [esi + 010h]
add edx, eax
cmp ebp, edx
jbe short loc_5cf38a
loc_5cf339:
mov al, byte ptr [esi + 022h]
test al, al
jne short loc_5cf351
mov eax, dword ptr [ebx]
mov dword ptr [eax + 014h], 045h
mov ecx, dword ptr [ebx]
push ebx
call dword ptr [ecx]
add esp, 4
loc_5cf351:
mov al, byte ptr [esi + 021h]
test al, al
je short loc_5cf367
push 1
push ebx
call near ptr ?do_sarray_io@D3DX@@YGXPAUjpeg_common_struct@1@PAUjvirt_sarray_control@1@H@Z
add esp, 8
mov byte ptr [esi + 021h], 0
loc_5cf367:
cmp edi, dword ptr [esi + 018h]
jbe short loc_5cf371
mov dword ptr [esi + 018h], edi
jmp short loc_5cf37f
loc_5cf371:
mov ecx, dword ptr [esi + 010h]
mov eax, ebp
sub eax, ecx
jns short loc_5cf37c
xor eax, eax
loc_5cf37c:
mov dword ptr [esi + 018h], eax
loc_5cf37f:
push 0
push ebx
call near ptr ?do_sarray_io@D3DX@@YGXPAUjpeg_common_struct@1@PAUjvirt_sarray_control@1@H@Z
add esp, 8
loc_5cf38a:
mov edi, dword ptr [esi + 01Ch]
cmp edi, ebp
jae short loc_5cf3e8
cmp edi, dword ptr [esp + 01Ch]
jae short loc_5cf3b4
mov al, byte ptr [esp + 024h]
test al, al
je short loc_5cf3b0
mov edx, dword ptr [ebx]
mov dword ptr [edx + 014h], 016h
mov eax, dword ptr [ebx]
push ebx
call dword ptr [eax]
add esp, 4
loc_5cf3b0:
mov edi, dword ptr [esp + 01Ch]
loc_5cf3b4:
mov al, byte ptr [esp + 024h]
test al, al
je short loc_5cf3bf
mov dword ptr [esi + 01Ch], ebp
loc_5cf3bf:
mov cl, byte ptr [esi + 020h]
test cl, cl
je short loc_5cf407
mov eax, dword ptr [esi + 018h]
mov ebx, dword ptr [esi + 8]
sub edi, eax
sub ebp, eax
cmp edi, ebp
jae short loc_5cf3e8
loc_5cf3d4:
mov ecx, dword ptr [esi]
mov edx, dword ptr [ecx + edi*4]
push ebx
push edx
call near ptr ?jzero_far@D3DX@@YGXPAXI@Z
add esp, 8
inc edi
cmp edi, ebp
jb short loc_5cf3d4
loc_5cf3e8:
mov al, byte ptr [esp + 024h]
test al, al
je short loc_5cf3f4
loc_5cf3f0:
mov byte ptr [esi + 021h], 1
loc_5cf3f4:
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
loc_5cf407:
test al, al
jne short loc_5cf3f0
mov eax, dword ptr [ebx]
mov dword ptr [eax + 014h], 016h
mov ecx, dword ptr [ebx]
push ebx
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
db 090h
.text ends
end
