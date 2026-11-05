.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern fOne:byte
extern sub_4509a0:near
public sub_669f60
.text segment byte public use32 'CODE'
sub_669f60:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 0Ch]
xor ecx, ecx
mov cx, word ptr [eax + 020h]
mov eax, dword ptr [edx]
sub esp, 0Ch
push esi
push ecx
push eax
lea ecx, [esp + 0Ch]
push ecx
mov ecx, offset ThePaths
call near ptr sub_4509a0
mov esi, dword ptr [eax]
mov ecx, dword ptr [esp + 018h]
mov edx, ecx
mov dword ptr [edx], esi
mov esi, dword ptr [eax + 4]
mov dword ptr [edx + 4], esi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
fld dword ptr [ecx + 8]
fadd dword ptr ds:[fOne]
pop esi
fstp dword ptr [ecx + 8]
add esp, 0Ch
ret 0Ch
db 090h,090h
.text ends
end
