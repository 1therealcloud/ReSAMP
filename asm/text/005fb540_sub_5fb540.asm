.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5fa130:near
public sub_5fb540
public loc_5fb57d
public loc_5fb57f
.text segment byte public use32 'CODE'
sub_5fb540:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 028h]
mov ecx, eax
test ecx, ecx
je short loc_5fb57d
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 3
jne short loc_5fb57d
xor eax, eax
cmp word ptr [esi + 0Eh], 05E1h
jne short loc_5fb57f
push eax
mov eax, dword ptr [esp + 014h]
push eax
push ecx
mov ecx, dword ptr [esp + 018h]
push ecx
call near ptr sub_5fa130
add esp, 010h
pop esi
ret
loc_5fb57d:
xor eax, eax
loc_5fb57f:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
