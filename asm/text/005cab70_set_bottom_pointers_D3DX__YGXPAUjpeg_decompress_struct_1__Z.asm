.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?set_bottom_pointers@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5cab97
public loc_5caba0
public loc_5cabc0
public loc_5cabd6
public loc_5cabda
public loc_5cabf0
public loc_5cabfb
public loc_5cac0b
.text segment byte public use32 'CODE'
?set_bottom_pointers@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
push ecx
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [esi + 0184h]
mov ebx, dword ptr [esi + 0C4h]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [esi + 024h]
xor ebp, ebp
test eax, eax
jle short loc_5cac0b
push edi
add ebx, 0Ch
jmp short loc_5caba0
loc_5cab97:
mov esi, dword ptr [esp + 018h]
jmp short loc_5caba0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5caba0:
mov ecx, dword ptr [ebx + 018h]
imul ecx, dword ptr [ebx]
mov eax, ecx
cdq
idiv dword ptr [esi + 0118h]
xor edx, edx
mov edi, eax
mov eax, dword ptr [ebx + 020h]
div ecx
mov esi, edx
test esi, esi
jne short loc_5cabc0
mov esi, ecx
loc_5cabc0:
test ebp, ebp
jne short loc_5cabd6
lea eax, [esi - 1]
cdq
idiv edi
mov ecx, eax
mov eax, dword ptr [esp + 010h]
inc ecx
mov dword ptr [eax + 030h], ecx
jmp short loc_5cabda
loc_5cabd6:
mov eax, dword ptr [esp + 010h]
loc_5cabda:
mov edx, dword ptr [eax + 028h]
mov eax, dword ptr [eax + edx*4 + 020h]
mov eax, dword ptr [eax + ebp*4]
lea edx, [edi + edi*1]
test edx, edx
jle short loc_5cabfb
lea ecx, [eax + esi*4]
mov eax, ecx
loc_5cabf0:
mov esi, dword ptr [ecx - 4]
mov dword ptr [eax], esi
add eax, 4
dec edx
jne short loc_5cabf0
loc_5cabfb:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [ecx + 024h]
inc ebp
add ebx, 054h
cmp ebp, eax
jl short loc_5cab97
pop edi
loc_5cac0b:
pop esi
pop ebp
pop ebx
pop ecx
ret
.text ends
end
