.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7e9280
public loc_7e92cc
public loc_7e92ea
.text segment byte public use32 'CODE'
sub_7e9280:
mov eax, dword ptr [esp + 4]
push ebx
mov edx, dword ptr [eax + 016B4h]
cmp edx, 8
jle short loc_7e92cc
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
inc ecx
pop ebx
mov dword ptr [eax + 014h], ecx
xor ecx, ecx
mov word ptr [eax + 016B0h], cx
mov dword ptr [eax + 016B4h], ecx
ret
loc_7e92cc:
xor ecx, ecx
cmp edx, ecx
jle short loc_7e92ea
mov edx, dword ptr [eax + 8]
mov bl, byte ptr [eax + 016B0h]
push esi
mov esi, dword ptr [eax + 014h]
mov byte ptr [edx + esi*1], bl
mov edx, dword ptr [eax + 014h]
inc edx
pop esi
mov dword ptr [eax + 014h], edx
loc_7e92ea:
mov word ptr [eax + 016B0h], cx
mov dword ptr [eax + 016B4h], ecx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
