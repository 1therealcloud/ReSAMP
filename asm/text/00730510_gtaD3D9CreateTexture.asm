.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern sub_72ff60:near
extern unk_c87c60:byte
extern unk_c87c68:byte
extern unk_c87c8c:byte
public _gtaD3D9CreateTexture
public loc_73051f
public loc_730550
public loc_730567
public loc_73056f
public loc_730581
public loc_730592
public loc_7305b9
public loc_7305bd
.text segment byte public use32 'CODE'
_gtaD3D9CreateTexture:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
cmp edi, 1
jle short loc_73051f
xor edi, edi
loc_73051f:
mov ebp, dword ptr [esp + 014h]
cmp ebp, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 020h]
jne short loc_73056f
mov esi, dword ptr ds:[unk_c87c60]
mov ecx, 1
cmp esi, ecx
jle short loc_73056f
fild dword ptr [esp + 014h]
mov edx, offset unk_c87c8c
fstp dword ptr [esp + 014h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_730550:
fild dword ptr [edx - 4]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 044h
jp short loc_730567
cmp edi, dword ptr [edx]
jne short loc_730567
cmp ebx, dword ptr [edx - 8]
je short loc_730592
loc_730567:
inc ecx
add edx, 01Ch
cmp ecx, esi
jl short loc_730550
loc_73056f:
mov ecx, dword ptr [esp + 018h]
push edi
push ecx
push ebp
push ebx
mov ecx, offset unk_c87c68
call near ptr sub_72ff60
loc_730581:
test eax, eax
mov ecx, dword ptr [esp + 024h]
mov dword ptr [ecx], eax
je short loc_7305bd
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_730592:
imul ecx, ecx, 01Ch
add ecx, offset unk_c87c68
mov eax, ecx
je short loc_73056f
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_7305b9
mov edx, dword ptr [eax + 010h]
dec edx
dec ecx
mov dword ptr [eax + 010h], edx
mov dword ptr [eax + 014h], ecx
mov eax, dword ptr [eax + 018h]
mov eax, dword ptr [eax + ecx*4]
jmp short loc_730581
loc_7305b9:
xor eax, eax
jmp short loc_730581
loc_7305bd:
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [eax]
push 0
push ecx
mov ecx, dword ptr [esp + 020h]
push 1
push ebx
push 0
push edi
push ecx
push ebp
push eax
call dword ptr [edx + 05Ch]
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
