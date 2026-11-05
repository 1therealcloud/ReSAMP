.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
public loc_5c5596
public loc_5c55c5
.text segment byte public use32 'CODE'
?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [eax]
mov ecx, ebx
sar ecx, 8
mov byte ptr [edx], cl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5596
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5596
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 018h
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c5596:
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [eax]
mov byte ptr [edx], bl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c55c5
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c55c5
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 018h
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
pop ecx
loc_5c55c5:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
