.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?do_barray_io@D3DX@@YGXPAUjpeg_common_struct@1@PAUjvirt_barray_control@1@H@Z
public loc_5cf26f
public loc_5cf273
public loc_5cf27e
public loc_5cf28e
public loc_5cf299
public loc_5cf2c0
public loc_5cf2d1
public loc_5cf2e2
.text segment byte public use32 'CODE'
?do_barray_io@D3DX@@YGXPAUjpeg_common_struct@1@PAUjvirt_barray_control@1@H@Z:
push ecx
mov eax, dword ptr [esi + 010h]
push ebx
mov ebx, dword ptr [esi + 018h]
push ebp
mov ebp, dword ptr [esi + 8]
shl ebp, 7
push edi
imul ebx, ebp
xor edi, edi
test eax, eax
mov dword ptr [esp + 0Ch], ebp
jle short loc_5cf2e2
jmp short loc_5cf273
loc_5cf26f:
mov ebp, dword ptr [esp + 0Ch]
loc_5cf273:
mov ecx, dword ptr [esi + 014h]
sub eax, edi
cmp ecx, eax
jge short loc_5cf27e
mov eax, ecx
loc_5cf27e:
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [esi + 01Ch]
add ecx, edi
sub edx, ecx
cmp eax, edx
jl short loc_5cf28e
mov eax, edx
loc_5cf28e:
mov edx, dword ptr [esi + 4]
sub edx, ecx
cmp eax, edx
jl short loc_5cf299
mov eax, edx
loc_5cf299:
test eax, eax
jle short loc_5cf2e2
imul eax, ebp
mov ebp, eax
mov al, byte ptr [esp + 018h]
test al, al
push ebp
push ebx
je short loc_5cf2c0
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + edi*4]
mov eax, dword ptr [esp + 01Ch]
push ecx
lea edx, [esi + 028h]
push edx
push eax
call dword ptr [esi + 02Ch]
jmp short loc_5cf2d1
loc_5cf2c0:
mov ecx, dword ptr [esi]
mov edx, dword ptr [ecx + edi*4]
mov ecx, dword ptr [esp + 01Ch]
push edx
lea eax, [esi + 028h]
push eax
push ecx
call dword ptr [eax]
loc_5cf2d1:
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi + 010h]
add edi, edx
add esp, 014h
add ebx, ebp
cmp edi, eax
jl short loc_5cf26f
loc_5cf2e2:
pop edi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
