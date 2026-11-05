.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d2be0:near
public sub_7daac0
public loc_7dab21
.text segment byte public use32 'CODE'
sub_7daac0:
sub esp, 8
mov al, 0Ah
push esi
mov esi, dword ptr [esp + 010h]
mov byte ptr [esp + 9], al
mov byte ptr [esp + 0Bh], al
xor eax, eax
mov al, byte ptr [esi + 012Ch]
mov ecx, 8
sub ecx, eax
mov byte ptr [esp + 4], 089h
lea edx, [esp + eax*1 + 4]
push ecx
push edx
push esi
mov byte ptr [esp + 011h], 050h
mov byte ptr [esp + 012h], 04Eh
mov byte ptr [esp + 013h], 047h
mov byte ptr [esp + 014h], 0Dh
mov byte ptr [esp + 016h], 01Ah
call near ptr sub_7d2be0
mov al, byte ptr [esi + 012Ch]
add esp, 0Ch
cmp al, 3
jae short loc_7dab21
mov eax, dword ptr [esi + 068h]
or ah, 010h
mov dword ptr [esi + 068h], eax
loc_7dab21:
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
