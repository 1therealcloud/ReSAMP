.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?next_marker@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
public ?read_restart_marker@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5cc62c
public loc_5cc671
public loc_5cc685
public loc_5cc694
.text segment byte public use32 'CODE'
?read_restart_marker@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 017Ch]
test eax, eax
jne short loc_5cc62c
push esi
call near ptr ?next_marker@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
add esp, 4
test al, al
je short loc_5cc694
loc_5cc62c:
mov eax, dword ptr [esi + 0194h]
mov eax, dword ptr [eax + 010h]
mov edx, dword ptr [esi + 017Ch]
lea ecx, [eax + 0D0h]
cmp edx, ecx
jne short loc_5cc685
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 062h
mov eax, dword ptr [esi + 0194h]
mov edx, dword ptr [eax + 010h]
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push 3
push esi
call dword ptr [eax + 4]
add esp, 8
mov dword ptr [esi + 017Ch], 0
loc_5cc671:
mov esi, dword ptr [esi + 0194h]
mov edx, dword ptr [esi + 010h]
inc edx
and edx, 7
mov dword ptr [esi + 010h], edx
mov al, 1
pop esi
ret
loc_5cc685:
mov ecx, dword ptr [esi + 018h]
push eax
push esi
call dword ptr [ecx + 014h]
add esp, 8
test al, al
jne short loc_5cc671
loc_5cc694:
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
