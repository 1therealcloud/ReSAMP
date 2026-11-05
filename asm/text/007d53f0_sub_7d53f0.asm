.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d53f0
public loc_7d541c
public loc_7d542b
public loc_7d543c
.text segment byte public use32 'CODE'
sub_7d53f0:
mov ecx, dword ptr [esp + 4]
xor eax, eax
test ecx, ecx
push esi
je short loc_7d543c
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
je short loc_7d543c
mov dl, byte ptr [ecx + 8]
test dl, dl
jns short loc_7d543c
mov edx, dword ptr [esp + 010h]
test edx, edx
je short loc_7d541c
mov eax, dword ptr [ecx + 070h]
mov dword ptr [edx], eax
mov eax, 080h
loc_7d541c:
mov edx, dword ptr [esp + 014h]
test edx, edx
je short loc_7d542b
mov esi, dword ptr [ecx + 074h]
or al, 080h
mov dword ptr [edx], esi
loc_7d542b:
mov esi, dword ptr [esp + 018h]
test esi, esi
je short loc_7d543c
xor edx, edx
or al, 080h
mov dl, byte ptr [ecx + 078h]
mov dword ptr [esi], edx
loc_7d543c:
pop esi
ret
db 090h,090h
.text ends
end
