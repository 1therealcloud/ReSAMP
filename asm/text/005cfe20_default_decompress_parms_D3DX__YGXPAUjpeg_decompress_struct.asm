.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?default_decompress_parms@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5cfe44
public loc_5cfe81
public loc_5cfe90
public loc_5cfe9b
public loc_5cfee0
public loc_5cfef0
public loc_5cff18
public loc_5cff27
public loc_5cff45
public loc_5cff48
public loc_5cff58
public loc_5cff63
.text segment byte public use32 'CODE'
?default_decompress_parms@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
mov eax, dword ptr [esi + 024h]
dec eax
push ebx
push edi
mov ebx, 0
je near ptr loc_5cff58
sub eax, 2
je short loc_5cfe9b
dec eax
je short loc_5cfe44
mov dword ptr [esi + 028h], ebx
mov dword ptr [esi + 02Ch], ebx
jmp near ptr loc_5cff63
loc_5cfe44:
cmp byte ptr [esi + 0108h], bl
mov edi, 4
je short loc_5cfe90
movzx eax, byte ptr [esi + 0109h]
sub eax, ebx
je short loc_5cfe90
sub eax, 2
je short loc_5cfe81
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 072h
movzx ecx, byte ptr [esi + 0109h]
mov edx, dword ptr [esi]
mov dword ptr [edx + 018h], ecx
mov eax, dword ptr [esi]
push -1
push esi
call dword ptr [eax + 4]
add esp, 8
loc_5cfe81:
mov dword ptr [esi + 028h], 5
mov dword ptr [esi + 02Ch], edi
jmp near ptr loc_5cff63
loc_5cfe90:
mov dword ptr [esi + 028h], edi
mov dword ptr [esi + 02Ch], edi
jmp near ptr loc_5cff63
loc_5cfe9b:
cmp byte ptr [esi + 0100h], bl
jne near ptr loc_5cff48
cmp byte ptr [esi + 0108h], bl
je short loc_5cfef0
movzx eax, byte ptr [esi + 0109h]
sub eax, ebx
je short loc_5cfee0
dec eax
je near ptr loc_5cff48
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 072h
movzx edx, byte ptr [esi + 0109h]
mov eax, dword ptr [esi]
mov dword ptr [eax + 018h], edx
mov ecx, dword ptr [esi]
push -1
push esi
call dword ptr [ecx + 4]
jmp short loc_5cff45
loc_5cfee0:
mov dword ptr [esi + 028h], 2
mov dword ptr [esi + 02Ch], 2
jmp short loc_5cff63
loc_5cfef0:
mov eax, dword ptr [esi + 0C4h]
mov ecx, dword ptr [eax]
cmp ecx, 1
mov edx, dword ptr [eax + 054h]
mov edi, dword ptr [eax + 0A8h]
jne short loc_5cff18
cmp edx, 2
jne short loc_5cff27
cmp edi, 3
jne short loc_5cff27
mov dword ptr [esi + 028h], edi
mov dword ptr [esi + 02Ch], edx
jmp short loc_5cff63
loc_5cff18:
cmp ecx, 052h
jne short loc_5cff27
cmp edx, 047h
jne short loc_5cff27
cmp edi, 042h
je short loc_5cfee0
loc_5cff27:
mov eax, dword ptr [esi]
add eax, 018h
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], edi
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 06Fh
mov eax, dword ptr [esi]
push 1
push esi
call dword ptr [eax + 4]
loc_5cff45:
add esp, 8
loc_5cff48:
mov dword ptr [esi + 028h], 3
mov dword ptr [esi + 02Ch], 2
jmp short loc_5cff63
loc_5cff58:
mov eax, 1
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], eax
loc_5cff63:
mov eax, 1
pop edi
mov dword ptr [esi + 038h], ebx
mov byte ptr [esi + 040h], bl
mov byte ptr [esi + 041h], bl
mov dword ptr [esi + 044h], ebx
mov byte ptr [esi + 04Ah], bl
mov byte ptr [esi + 050h], bl
mov dword ptr [esi + 074h], ebx
mov byte ptr [esi + 058h], bl
mov byte ptr [esi + 059h], bl
mov byte ptr [esi + 05Ah], bl
mov dword ptr [esi + 030h], eax
mov dword ptr [esi + 034h], eax
mov dword ptr [esi + 03Ch], 03FF00000h
mov byte ptr [esi + 048h], al
mov byte ptr [esi + 049h], al
mov dword ptr [esi + 04Ch], 2
mov dword ptr [esi + 054h], 0100h
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
