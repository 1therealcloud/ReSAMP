.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CStuntJumpManager17mp_poolStuntJumpsE:byte
extern _ZdaPv:near
extern _ZdlPv:near
public _ZN17CStuntJumpManager8ShutdownEv
public loc_49cbf2
public loc_49cbfc
public loc_49cc06
.text segment byte public use32 'CODE'
_ZN17CStuntJumpManager8ShutdownEv:
push ebx
push esi
mov esi, dword ptr ds:[_ZN17CStuntJumpManager17mp_poolStuntJumpsE]
xor ebx, ebx
cmp esi, ebx
je short loc_49cc06
mov eax, dword ptr [esi + 8]
cmp eax, ebx
push edi
lea edi, [esi + 8]
jle short loc_49cbfc
cmp byte ptr [esi + 010h], bl
je short loc_49cbf2
mov eax, dword ptr [esi]
push eax
call near ptr _ZdaPv
mov ecx, dword ptr [esi + 4]
push ecx
call near ptr _ZdaPv
add esp, 8
loc_49cbf2:
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], ebx
mov dword ptr [edi], ebx
mov dword ptr [esi + 0Ch], ebx
loc_49cbfc:
push esi
call near ptr _ZdlPv
add esp, 4
pop edi
loc_49cc06:
pop esi
mov dword ptr ds:[_ZN17CStuntJumpManager17mp_poolStuntJumpsE], ebx
pop ebx
ret
db 090h
.text ends
end
