.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z14RwRasterUnlockP8RwRaster:near
extern _rasterRoadsignfont:byte
extern sub_6fe260:near
public _renderRoadsignText
public loc_6feba2
public loc_6feba9
public loc_6febb9
public loc_6febd3
public loc_6fec20
public loc_6fec81
.text segment byte public use32 'CODE'
_renderRoadsignText:
sub esp, 014h
push esi
mov esi, dword ptr [esp + 02Ch]
push 5
push 0
push esi
call near ptr _Z12RwRasterLockP8RwRasterhi
add esp, 0Ch
test eax, eax
je short loc_6feba2
mov ecx, dword ptr ds:[_rasterRoadsignfont]
test ecx, ecx
je short loc_6feba2
mov ecx, dword ptr [esp + 024h]
mov ecx, dword ptr [ecx + 018h]
test ecx, ecx
mov dword ptr [esp + 014h], ecx
jne short loc_6feba9
loc_6feba2:
xor al, al
pop esi
add esp, 014h
ret
loc_6feba9:
push ebp
mov ebp, dword ptr [esi + 018h]
test ebp, ebp
jne short loc_6febb9
pop ebp
xor al, al
pop esi
add esp, 014h
ret
loc_6febb9:
mov edx, dword ptr [esp + 024h]
xor ecx, ecx
test edx, edx
mov dword ptr [esp + 010h], ecx
jle near ptr loc_6fec81
mov esi, eax
push ebx
mov dword ptr [esp + 018h], esi
push edi
loc_6febd3:
mov eax, 1
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 010h], eax
lea edx, [esp + 010h]
push edx
mov edx, dword ptr [esp + 02Ch]
lea eax, [esp + 018h]
push eax
mov al, byte ptr [ecx + edx*1]
call near ptr sub_6fe260
mov eax, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 01Ch]
mov ecx, dword ptr ds:[_rasterRoadsignfont]
shl eax, 6
add eax, edi
shl eax, 5
add esp, 8
add eax, ecx
lea ecx, [eax + 010h]
lea edx, [esi + 010h]
mov edi, 010h
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6fec20:
mov ebx, dword ptr [eax]
mov dword ptr [esi], ebx
mov ebx, dword ptr [eax + 4]
mov dword ptr [esi + 4], ebx
mov ebx, dword ptr [ecx - 8]
mov dword ptr [edx - 8], ebx
mov ebx, dword ptr [ecx - 4]
mov dword ptr [edx - 4], ebx
mov ebx, dword ptr [ecx]
mov dword ptr [edx], ebx
mov ebx, dword ptr [ecx + 4]
mov dword ptr [edx + 4], ebx
mov ebx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ebx
mov ebx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 0Ch], ebx
mov ebx, dword ptr [esp + 020h]
add eax, ebx
add ecx, ebx
add esi, ebp
add edx, ebp
dec edi
jne short loc_6fec20
mov ecx, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 02Ch]
inc ecx
add esi, 020h
cmp ecx, eax
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], esi
jl near ptr loc_6febd3
mov esi, dword ptr [esp + 038h]
pop edi
pop ebx
loc_6fec81:
push esi
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 4
pop ebp
mov al, 1
pop esi
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
