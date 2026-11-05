.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public __rwD3D9RGBToPixel
public loc_7fee73
public loc_7fee9e
public loc_7feec2
public loc_7feef9
public loc_7fef45
public loc_7fefa6
public loc_7fefbb
public loc_7fefe5
public loc_7feff6
public loc_7ff028
public loc_7ff057
.text segment byte public use32 'CODE'
__rwD3D9RGBToPixel:
mov eax, dword ptr [esp + 0Ch]
sub esp, 8
and eax, 0F00h
cmp eax, 0400h
push esi
jg near ptr loc_7fefa6
je near ptr loc_7fef45
cmp eax, 0200h
jg near ptr loc_7feef9
je short loc_7feec2
test eax, eax
je short loc_7fee9e
cmp eax, 0100h
jne near ptr loc_7fefbb
mov eax, dword ptr [esp + 014h]
mov dl, byte ptr [eax + 3]
mov cl, byte ptr [eax]
and edx, 080h
and ecx, 0F8h
add edx, edx
or edx, ecx
loc_7fee73:
mov cl, byte ptr [eax + 1]
pop esi
shl edx, 5
and ecx, 0F8h
or edx, ecx
xor ecx, ecx
mov cl, byte ptr [eax + 2]
mov eax, dword ptr [esp + 0Ch]
shl edx, 2
shr ecx, 3
or edx, ecx
mov dword ptr [eax], edx
mov eax, 1
add esp, 8
ret
loc_7fee9e:
mov edx, dword ptr [esp + 014h]
push 0500h
lea eax, [esp + 018h]
push edx
push eax
call near ptr __rwD3D9RGBToPixel
add esp, 0Ch
test eax, eax
jne near ptr loc_7ff057
pop esi
add esp, 8
ret
loc_7feec2:
mov eax, dword ptr [esp + 014h]
pop esi
mov dl, byte ptr [eax]
mov cl, byte ptr [eax + 1]
and edx, 0F8h
and ecx, 0FCh
shl edx, 5
or edx, ecx
xor ecx, ecx
mov cl, byte ptr [eax + 2]
mov eax, dword ptr [esp + 0Ch]
shl edx, 3
shr ecx, 3
or edx, ecx
mov dword ptr [eax], edx
mov eax, 1
add esp, 8
ret
loc_7feef9:
cmp eax, 0300h
jne near ptr loc_7fefbb
mov esi, dword ptr [esp + 014h]
mov dl, byte ptr [esi + 3]
mov al, byte ptr [esi]
mov cl, byte ptr [esi + 1]
and edx, 0F0h
shl edx, 4
and eax, 0F0h
and ecx, 0F0h
or edx, eax
xor eax, eax
mov al, byte ptr [esi + 2]
pop esi
shr eax, 4
shl edx, 4
or ecx, eax
mov eax, dword ptr [esp + 0Ch]
or edx, ecx
mov dword ptr [eax], edx
mov eax, 1
add esp, 8
ret
loc_7fef45:
mov esi, dword ptr [esp + 014h]
xor eax, eax
mov al, byte ptr [esi + 1]
lea ecx, [eax*8]
sub ecx, eax
lea edx, [eax + ecx*4]
lea ecx, [eax + edx*2]
xor eax, eax
mov al, byte ptr [esi + 2]
lea edx, [eax + eax*4]
lea eax, [eax + edx*2]
xor edx, edx
mov dl, byte ptr [esi]
add ecx, eax
imul edx, edx, 01Eh
add ecx, edx
mov eax, 051EB851Fh
imul ecx
sar edx, 5
mov eax, edx
xor ecx, ecx
mov cl, byte ptr [esi + 3]
pop esi
shr eax, 01Fh
add edx, eax
mov eax, 080808081h
imul edx, ecx
mul edx
mov eax, dword ptr [esp + 0Ch]
shr edx, 7
mov dword ptr [eax], edx
mov eax, 1
add esp, 8
ret
loc_7fefa6:
cmp eax, 0500h
je short loc_7ff028
cmp eax, 0600h
je short loc_7feff6
cmp eax, 0A00h
je short loc_7fefe5
loc_7fefbb:
push 08000000Dh
mov dword ptr [esp + 8], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 8]
mov dword ptr [esp + 0Ch], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop esi
add esp, 8
ret
loc_7fefe5:
mov eax, dword ptr [esp + 014h]
mov dl, byte ptr [eax]
and edx, 0F8h
jmp near ptr loc_7fee73
loc_7feff6:
mov eax, dword ptr [esp + 014h]
xor edx, edx
xor ecx, ecx
pop esi
mov dl, byte ptr [eax]
mov cl, byte ptr [eax + 1]
or edx, 0FFFFFF00h
shl edx, 8
or edx, ecx
xor ecx, ecx
mov cl, byte ptr [eax + 2]
mov eax, dword ptr [esp + 0Ch]
shl edx, 8
or edx, ecx
mov dword ptr [eax], edx
mov eax, 1
add esp, 8
ret
loc_7ff028:
mov eax, dword ptr [esp + 014h]
xor edx, edx
xor ecx, ecx
pop esi
mov dh, byte ptr [eax + 3]
mov cl, byte ptr [eax + 1]
mov dl, byte ptr [eax]
shl edx, 8
or edx, ecx
xor ecx, ecx
mov cl, byte ptr [eax + 2]
mov eax, dword ptr [esp + 0Ch]
shl edx, 8
or edx, ecx
mov dword ptr [eax], edx
mov eax, 1
add esp, 8
ret
loc_7ff057:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
pop esi
mov dword ptr [eax], edx
mov eax, 1
add esp, 8
ret
db 090h,090h,090h,090h,090h
.text ends
end
