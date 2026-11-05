.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9GetCurrentD3DDevice:near
extern _Z13RwImageCreateiii:near
extern _Z21RwImageAllocatePixelsP7RwImage:near
extern __imp__GetWindowRect@8:byte
extern unk_c17054:byte
public _Z12psGrabScreenP8RwCamera
public loc_745336
public loc_74533a
public loc_745381
public loc_745390
public loc_7453b2
public loc_7453ca
public loc_7453d3
.text segment byte public use32 'CODE'
_Z12psGrabScreenP8RwCamera:
sub esp, 02Ch
push ebp
push esi
call near ptr _RwD3D9GetCurrentD3DDevice
lea ecx, [esp + 014h]
push ecx
mov esi, eax
mov eax, dword ptr [esi]
push 0
push esi
call dword ptr [eax + 020h]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esi]
push 0
lea eax, [esp + 0Ch]
push eax
mov eax, dword ptr [esp + 01Ch]
push 2
push 015h
push ecx
push eax
push esi
call dword ptr [edx + 090h]
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [esi]
push edx
push 0
push esi
call dword ptr [ecx + 084h]
mov eax, dword ptr ds:[unk_c17054]
mov ecx, dword ptr [eax + 8]
test ecx, ecx
jne short loc_745336
mov edx, dword ptr [eax]
lea ecx, [esp + 024h]
push ecx
push edx
call dword ptr ds:[__imp__GetWindowRect@8]
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 02Ch]
mov ebp, dword ptr [esp + 028h]
sub eax, ecx
mov ecx, dword ptr [esp + 030h]
sub ecx, ebp
mov dword ptr [esp + 018h], ecx
push 010h
lea ecx, [esp + 028h]
mov dword ptr [esp + 018h], eax
push ecx
jmp short loc_74533a
loc_745336:
push 010h
push 0
loc_74533a:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [eax]
lea ecx, [esp + 014h]
push ecx
push eax
call dword ptr [edx + 034h]
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 014h]
push 020h
push edx
push eax
call near ptr _Z13RwImageCreateiii
mov ebp, eax
add esp, 0Ch
test ebp, ebp
je short loc_7453d3
push edi
push ebp
call near ptr _Z21RwImageAllocatePixelsP7RwImage
mov ecx, dword ptr [esp + 020h]
mov eax, dword ptr [ebp + 014h]
add esp, 4
xor edi, edi
test ecx, ecx
jbe short loc_7453ca
mov edx, dword ptr [esp + 018h]
push ebx
mov bl, 0FFh
loc_745381:
xor esi, esi
test edx, edx
jbe short loc_7453b2
mov ecx, dword ptr [esp + 018h]
inc ecx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_745390:
mov dl, byte ptr [ecx + 1]
mov byte ptr [eax], dl
mov dl, byte ptr [ecx]
mov byte ptr [eax + 1], dl
mov dl, byte ptr [ecx - 1]
mov byte ptr [eax + 2], dl
mov byte ptr [eax + 3], bl
mov edx, dword ptr [esp + 01Ch]
add eax, 4
add ecx, 4
inc esi
cmp esi, edx
jb short loc_745390
loc_7453b2:
mov ecx, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 018h]
add esi, ecx
mov ecx, dword ptr [esp + 020h]
inc edi
cmp edi, ecx
mov dword ptr [esp + 018h], esi
jb short loc_745381
pop ebx
loc_7453ca:
pop edi
pop esi
mov eax, ebp
pop ebp
add esp, 02Ch
ret
loc_7453d3:
pop esi
xor eax, eax
pop ebp
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
