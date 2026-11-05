.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z20IsEntityPointerValidP7CEntity:near
extern _ZN6CPools11ms_pPedPoolE:byte
public _Z17IsPedPointerValidP4CPed
public loc_5e8a63
public loc_5e8a68
public loc_5e8a88
public loc_5e8aa5
.text segment byte public use32 'CODE'
_Z17IsPedPointerValidP4CPed:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edx, dword ptr [edi]
mov ecx, esi
sub ecx, edx
mov eax, 041EE7CA7h
imul ecx
sar edx, 9
mov eax, edx
shr eax, 01Fh
add edx, eax
js short loc_5e8a63
cmp edx, dword ptr [edi + 8]
jge short loc_5e8a63
mov ecx, dword ptr [edi + 4]
cmp byte ptr [edx + ecx*1], 0
jns short loc_5e8a68
loc_5e8a63:
pop edi
xor al, al
pop esi
ret
loc_5e8a68:
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_5e8a88
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_5e8a88
pop edi
pop esi
mov dword ptr [esp + 4], eax
jmp near ptr _Z20IsEntityPointerValidP7CEntity
loc_5e8a88:
mov eax, dword ptr [esi + 0B0h]
test eax, eax
jne short loc_5e8aa5
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp esi, eax
je short loc_5e8aa5
pop edi
xor eax, eax
pop esi
ret
loc_5e8aa5:
pop edi
mov eax, 1
pop esi
ret
db 090h,090h,090h
.text ends
end
