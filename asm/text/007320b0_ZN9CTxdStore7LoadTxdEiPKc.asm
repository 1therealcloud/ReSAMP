.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _txdReadWithParent:near
extern aS:byte
extern sprintf:near
public _ZN9CTxdStore7LoadTxdEiPKc
public loc_7320d0
.text segment byte public use32 'CODE'
_ZN9CTxdStore7LoadTxdEiPKc:
mov eax, dword ptr [esp + 8]
sub esp, 0104h
push eax
lea ecx, [esp + 4]
push offset aS
push ecx
call near ptr sprintf
add esp, 0Ch
push ebx
push esi
nop
loc_7320d0:
lea edx, [esp + 8]
push edx
push 1
push 2
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
mov esi, eax
add esp, 0Ch
test esi, esi
je short loc_7320d0
mov eax, dword ptr [esp + 0110h]
push esi
push eax
call near ptr _txdReadWithParent
push 0
push esi
mov bl, al
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 010h
pop esi
mov al, bl
pop ebx
add esp, 0104h
ret
db 090h,090h,090h
.text ends
end
