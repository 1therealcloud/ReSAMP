.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d50c0
public loc_7d5120
.text segment byte public use32 'CODE'
sub_7d50c0:
mov eax, dword ptr [esp + 4]
push esi
test eax, eax
je short loc_7d5120
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short loc_7d5120
mov ecx, dword ptr [eax + 8]
test ch, 010h
je short loc_7d5120
mov esi, dword ptr [esp + 010h]
test esi, esi
je short loc_7d5120
mov edx, dword ptr [esp + 018h]
test edx, edx
je short loc_7d5120
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
je short loc_7d5120
push edi
mov edi, dword ptr [eax + 0C4h]
mov dword ptr [esi], edi
mov esi, dword ptr [eax + 0C8h]
mov dword ptr [edx], esi
mov edx, dword ptr [eax + 0CCh]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 018h]
xor ecx, ecx
pop edi
mov cl, byte ptr [eax + 0D0h]
mov eax, 01000h
mov dword ptr [edx], ecx
pop esi
ret
loc_7d5120:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
