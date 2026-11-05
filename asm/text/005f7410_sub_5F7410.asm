.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5F7410
public loc_5f7431
.text segment byte public use32 'CODE'
_sub_5F7410:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0290h]
test ecx, ecx
je short loc_5f7431
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 0290h], ecx
pop esi
ret 4
loc_5f7431:
mov edx, dword ptr [esp + 8]
mov dword ptr [esi + 0290h], edx
pop esi
ret 4
db 090h
.text ends
end
