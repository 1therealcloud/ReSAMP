.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern connect:near
extern htons:near
extern inet_addr:near
extern socket:near
public _ZN10CNetworkPC7ConnectEjPc
.text segment byte public use32 'CODE'
_ZN10CNetworkPC7ConnectEjPc:
sub esp, 010h
push esi
push 0
push 1
push 2
call near ptr socket
mov esi, eax
mov eax, dword ptr [esp + 018h]
push eax
mov word ptr [esp + 8], 2
call near ptr htons
mov ecx, dword ptr [esp + 01Ch]
push ecx
mov word ptr [esp + 0Ah], ax
call near ptr inet_addr
push 010h
lea edx, [esp + 8]
push edx
push esi
mov dword ptr [esp + 014h], eax
call near ptr connect
inc eax
neg eax
sbb eax, eax
and eax, esi
pop esi
add esp, 010h
ret 8
.text ends
end
