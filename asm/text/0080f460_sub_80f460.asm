.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _StalacTiteAlloc:near
public sub_80f460
public loc_80f4a8
.text segment byte public use32 'CODE'
sub_80f460:
push esi
push edi
push 014h
call near ptr _StalacTiteAlloc
mov esi, eax
add esp, 4
test esi, esi
je short loc_80f4a8
mov edi, dword ptr [esp + 010h]
lea eax, [edi + edi*8]
shl eax, 2
push eax
call near ptr _StalacTiteAlloc
add esp, 4
mov dword ptr [esi + 0Ch], eax
test eax, eax
je short loc_80f4a8
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 4], edi
mov dword ptr [esi], 0
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 8], 0
mov eax, esi
pop edi
pop esi
ret
loc_80f4a8:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h
.text ends
end
