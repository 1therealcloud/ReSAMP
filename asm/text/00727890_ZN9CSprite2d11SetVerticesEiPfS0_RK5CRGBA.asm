.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CSprite2d11NearScreenZE:byte
extern _ZN9CSprite2d13RecipNearClipE:byte
extern unk_858fc4:byte
extern unk_c8046c:byte
public _ZN9CSprite2d11SetVerticesEiPfS0_RK5CRGBA
public loc_7278c0
public loc_727915
.text segment byte public use32 'CODE'
_ZN9CSprite2d11SetVerticesEiPfS0_RK5CRGBA:
mov eax, dword ptr [esp + 4]
fld dword ptr ds:[_ZN9CSprite2d11NearScreenZE]
push edi
xor edi, edi
test eax, eax
jle short loc_727915
mov edx, dword ptr [esp + 010h]
fadd dword ptr ds:[unk_858fc4]
push ebx
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
mov esi, dword ptr [esp + 020h]
mov eax, offset unk_c8046c
lea ecx, [edx + 4]
sub ebp, edx
loc_7278c0:
mov edx, dword ptr [esp + 018h]
fld dword ptr [edx + edi*8]
mov edx, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
fstp dword ptr [eax - 4]
fld dword ptr [ecx + ebp*1]
mov dword ptr [eax + 8], edx
fstp dword ptr [eax]
add ecx, 8
fst dword ptr [eax + 4]
add eax, 01Ch
fld dword ptr [ecx - 0Ch]
fstp dword ptr [eax - 0Ch]
mov edx, dword ptr [ecx - 8]
mov dword ptr [eax - 8], edx
movzx ebx, byte ptr [esi + 1]
xor edx, edx
mov dh, byte ptr [esi + 3]
mov dl, byte ptr [esi]
shl edx, 8
or edx, ebx
movzx ebx, byte ptr [esi + 2]
shl edx, 8
or edx, ebx
mov dword ptr [eax - 010h], edx
mov edx, dword ptr [esp + 014h]
inc edi
cmp edi, edx
jl short loc_7278c0
pop esi
pop ebp
pop ebx
loc_727915:
fstp st(0)
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
