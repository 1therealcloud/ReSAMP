.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader17LoadCollisionFileEPKch:near
extern _ZN9CColStore11ms_pColPoolE:byte
public _ZN9CColStore7LoadColEiPKc
public loc_4106a8
public loc_4106b1
.text segment byte public use32 'CODE'
_ZN9CColStore7LoadColEiPKc:
mov ecx, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
push esi
jns short loc_4106a8
xor esi, esi
jmp short loc_4106b1
loc_4106a8:
mov edx, dword ptr [ecx]
mov esi, eax
imul esi, esi, 02Ch
add esi, edx
loc_4106b1:
push eax
mov eax, dword ptr [esp + 010h]
push eax
call near ptr _ZN11CFileLoader17LoadCollisionFileEPKch
add esp, 8
mov byte ptr [esi + 028h], 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
