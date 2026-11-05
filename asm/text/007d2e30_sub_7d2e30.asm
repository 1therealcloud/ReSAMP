.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7e10a0:near
public sub_7d2e30
public loc_7d2e4f
public loc_7d2e54
public loc_7d2e73
.text segment byte public use32 'CODE'
sub_7d2e30:
push esi
mov esi, dword ptr [esp + 8]
test byte ptr [esi + 011Ch], 020h
mov eax, dword ptr [esi + 06Ch]
je short loc_7d2e4f
and eax, 0300h
cmp eax, 0300h
jne short loc_7d2e54
pop esi
ret
loc_7d2e4f:
test ah, 8
jne short loc_7d2e73
loc_7d2e54:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 0110h]
push ecx
push edx
push eax
call near ptr sub_7e10a0
add esp, 0Ch
mov dword ptr [esi + 0110h], eax
loc_7d2e73:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
