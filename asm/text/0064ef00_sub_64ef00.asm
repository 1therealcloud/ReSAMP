.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6d1e20:near
public sub_64ef00
public loc_64ef5f
.text segment byte public use32 'CODE'
sub_64ef00:
cmp dword ptr [esp + 8], 0Ah
push esi
jne short loc_64ef5f
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 0590h]
test eax, eax
jne short loc_64ef5f
mov eax, dword ptr [esi]
push 0Ah
mov ecx, esi
call dword ptr [eax + 094h]
test al, al
jne short loc_64ef5f
mov edx, dword ptr [esi]
push 0Ah
mov ecx, esi
call dword ptr [edx + 08Ch]
test al, al
je short loc_64ef5f
mov eax, dword ptr [esp + 010h]
push eax
mov ecx, esi
call near ptr sub_6d1e20
test al, al
je short loc_64ef5f
mov eax, dword ptr [esi + 0460h]
test eax, eax
je short loc_64ef5f
cmp byte ptr [eax + 0484h], 2
je short loc_64ef5f
mov al, byte ptr [esi + 0429h]
loc_64ef5f:
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
