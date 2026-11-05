.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN5CPoolI8COctTreeS0_E4InitEv
public loc_5a7326
public loc_5a7346
.text segment byte public use32 'CODE'
_ZN5CPoolI8COctTreeS0_E4InitEv:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 8]
mov dword ptr [ecx], eax
xor eax, eax
cmp esi, eax
mov dword ptr [ecx + 4], edx
mov byte ptr [ecx + 010h], al
mov dword ptr [ecx + 8], esi
mov dword ptr [ecx + 0Ch], 0FFFFFFFFh
jle short loc_5a7346
push ebx
loc_5a7326:
mov edx, dword ptr [ecx + 4]
mov bl, byte ptr [edx + eax*1]
add edx, eax
or bl, 080h
mov byte ptr [edx], bl
mov edx, dword ptr [ecx + 4]
mov bl, byte ptr [edx + eax*1]
add edx, eax
and bl, 080h
inc eax
cmp eax, esi
mov byte ptr [edx], bl
jl short loc_5a7326
pop ebx
loc_5a7346:
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
