.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN6CPools11ms_pPedPoolE:byte
public _ZN4CPed14IsPointerValidEv
public loc_5e4271
public loc_5e4276
.text segment byte public use32 'CODE'
_ZN4CPed14IsPointerValidEv:
push esi
push edi
mov edi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edx, dword ptr [edi]
mov esi, ecx
sub ecx, edx
mov eax, 041EE7CA7h
imul ecx
mov ecx, dword ptr [edi + 4]
sar edx, 9
mov eax, edx
shr eax, 01Fh
add edx, eax
movzx eax, byte ptr [ecx + edx*1]
shl edx, 8
add eax, edx
sar eax, 8
test eax, eax
jl short loc_5e4276
cmp eax, 08Ch
jge short loc_5e4276
mov eax, dword ptr [esi + 0B0h]
test eax, eax
jne short loc_5e4271
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp esi, eax
jne short loc_5e4276
loc_5e4271:
pop edi
mov al, 1
pop esi
ret
loc_5e4276:
pop edi
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
