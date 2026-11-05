.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_818570:near
public sub_4e7860
public loc_4e7881
.text segment byte public use32 'CODE'
sub_4e7860:
sub esp, 0Ch
mov dl, byte ptr [ecx + 0Ch]
xor eax, eax
db 03Ah,0D0h ; cmp dl, al
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov dword ptr [esp + 8], eax
mov dword ptr [esp + 4], eax
jne short loc_4e7881
or eax, 0FFFFFFFFh
add esp, 0Ch
ret 8
loc_4e7881:
lea eax, [esp + 4]
push eax
lea edx, [esp + 0Ch]
push edx
mov edx, dword ptr [esp + 01Ch]
lea eax, [esp + 8]
push eax
mov eax, dword ptr [esp + 01Ch]
push edx
push eax
mov eax, dword ptr [ecx + 0B0h]
lea edx, [ecx + 054h]
mov ecx, dword ptr [ecx + 018h]
push edx
push eax
push ecx
call near ptr sub_818570
mov eax, dword ptr [esp + 020h]
add esp, 020h
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
