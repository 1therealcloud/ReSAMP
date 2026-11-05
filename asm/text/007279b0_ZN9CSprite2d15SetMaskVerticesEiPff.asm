.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CSprite2d13RecipNearClipE:byte
extern unk_c8046c:byte
public _ZN9CSprite2d15SetMaskVerticesEiPff
public loc_7279c5
public loc_7279f1
.text segment byte public use32 'CODE'
_ZN9CSprite2d15SetMaskVerticesEiPff:
push esi
mov esi, dword ptr [esp + 8]
xor ecx, ecx
test esi, esi
jle short loc_7279f1
mov edx, dword ptr [esp + 0Ch]
mov eax, offset unk_c8046c
push ebx
loc_7279c5:
fld dword ptr [edx + ecx*8]
mov ebx, dword ptr [esp + 014h]
fstp dword ptr [eax - 4]
fld dword ptr [edx + ecx*8 + 4]
mov dword ptr [eax + 4], ebx
mov ebx, dword ptr ds:[_ZN9CSprite2d13RecipNearClipE]
fstp dword ptr [eax]
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 0Ch], 0
inc ecx
add eax, 01Ch
cmp ecx, esi
jl short loc_7279c5
pop ebx
loc_7279f1:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
