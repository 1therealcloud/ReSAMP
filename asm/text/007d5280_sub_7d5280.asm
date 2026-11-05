.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d5280
public loc_7d52cb
.text segment byte public use32 'CODE'
sub_7d5280:
mov eax, dword ptr [esp + 4]
push esi
test eax, eax
je short loc_7d52cb
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short loc_7d52cb
mov ecx, dword ptr [eax + 8]
test ch, 1
je short loc_7d52cb
mov esi, dword ptr [esp + 010h]
test esi, esi
je short loc_7d52cb
mov edx, dword ptr [esp + 014h]
test edx, edx
je short loc_7d52cb
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
je short loc_7d52cb
push edi
mov edi, dword ptr [eax + 064h]
mov dword ptr [esi], edi
mov esi, dword ptr [eax + 068h]
mov dword ptr [edx], esi
xor edx, edx
mov dl, byte ptr [eax + 06Ch]
pop edi
mov dword ptr [ecx], edx
mov eax, 0100h
pop esi
ret
loc_7d52cb:
xor eax, eax
pop esi
ret
db 090h
.text ends
end
