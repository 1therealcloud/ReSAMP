.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?initial_setup@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?start_input_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
public ?consume_markers@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5ca73b
public loc_5ca780
public loc_5ca797
public loc_5ca7ad
public loc_5ca7c5
public loc_5ca7ce
.text segment byte public use32 'CODE'
?consume_markers@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esi + 0190h]
mov al, byte ptr [edi + 011h]
test al, al
je short loc_5ca73b
pop edi
mov eax, 2
pop esi
ret
loc_5ca73b:
mov eax, dword ptr [esi + 0194h]
push ebx
push esi
call dword ptr [eax + 4]
add esp, 4
mov ebx, eax
dec eax
je short loc_5ca797
dec eax
jne short loc_5ca7ce
mov al, byte ptr [edi + 014h]
test al, al
mov byte ptr [edi + 011h], 1
je short loc_5ca780
mov ecx, dword ptr [esi + 0194h]
mov al, byte ptr [ecx + 0Dh]
test al, al
je short loc_5ca7ce
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 03Bh
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
mov eax, ebx
pop ebx
pop edi
pop esi
ret
loc_5ca780:
mov eax, dword ptr [esi + 07Ch]
cmp dword ptr [esi + 084h], eax
jle short loc_5ca7ce
mov dword ptr [esi + 084h], eax
mov eax, ebx
pop ebx
pop edi
pop esi
ret
loc_5ca797:
mov al, byte ptr [edi + 014h]
test al, al
je short loc_5ca7ad
call near ptr ?initial_setup@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov eax, ebx
pop ebx
mov byte ptr [edi + 014h], 0
pop edi
pop esi
ret
loc_5ca7ad:
mov al, byte ptr [edi + 010h]
test al, al
jne short loc_5ca7c5
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 023h
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5ca7c5:
push esi
call near ptr ?start_input_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
add esp, 4
loc_5ca7ce:
mov eax, ebx
pop ebx
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
