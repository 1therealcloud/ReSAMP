.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CSprite2d11NearScreenZE:byte
extern _ZN9CSprite2d13RecipNearClipE:byte
extern unk_c8046c:byte
public _ZN9CSprite2d11SetVerticesEiPfP5CRGBA
public loc_727950
public loc_7279a0
.text segment byte public use32 'CODE'
_ZN9CSprite2d11SetVerticesEiPfP5CRGBA:
push ecx
mov eax, dword ptr ds:[_ZN9CSprite2d11NearScreenZE]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr [esp + 8]
push esi
xor esi, esi
test eax, eax
jle short loc_7279a0
mov ecx, dword ptr [esp + 014h]
push ebx
push ebp
push edi
mov edi, dword ptr [esp + 01Ch]
mov eax, offset unk_c8046c
inc ecx
mov ebp, 03F800000h
jmp short loc_727950
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_727950:
fld dword ptr [edi + esi*8]
mov edx, dword ptr [esp + 010h]
fstp dword ptr [eax - 4]
fld dword ptr [edi + esi*8 + 4]
mov dword ptr [eax + 4], edx
mov edx, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
mov dword ptr [eax + 8], edx
xor edx, edx
mov dword ptr [eax + 010h], ebp
mov dword ptr [eax + 014h], ebp
fstp dword ptr [eax]
mov dh, byte ptr [ecx + 2]
movzx ebx, byte ptr [ecx]
add ecx, 4
add eax, 01Ch
mov dl, byte ptr [ecx - 5]
shl edx, 8
or edx, ebx
movzx ebx, byte ptr [ecx - 3]
shl edx, 8
or edx, ebx
mov dword ptr [eax - 010h], edx
mov edx, dword ptr [esp + 018h]
inc esi
cmp esi, edx
jl short loc_727950
pop edi
pop ebp
pop ebx
loc_7279a0:
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
