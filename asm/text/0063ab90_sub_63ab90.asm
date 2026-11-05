.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_6D3000:near
extern sub_64e550:near
public sub_63ab90
public loc_63abfc
.text segment byte public use32 'CODE'
sub_63ab90:
push ecx
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
push 1
push eax
push ecx
call near ptr sub_64e550
mov ecx, dword ptr [esi + 0Ch]
add esp, 0Ch
mov ebx, eax
push ebx
call near ptr dummy_6D3000
mov eax, dword ptr [esi + 0Ch]
mov byte ptr [esi + 044h], bl
mov byte ptr [esi + 028h], 1
inc byte ptr [eax + 0485h]
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_63abfc
mov edx, dword ptr [esi + 0Ch]
push 1
push eax
push edx
call near ptr sub_64e550
mov byte ptr [esp + 014h], al
movzx eax, al
add esp, 0Ch
cmp eax, ebx
je short loc_63abfc
mov ecx, dword ptr [esp + 8]
push ecx
mov ecx, dword ptr [esi + 0Ch]
call near ptr dummy_6D3000
mov al, byte ptr [esi + 044h]
mov dl, byte ptr [esp + 8]
or al, dl
mov byte ptr [esi + 044h], al
loc_63abfc:
pop esi
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
