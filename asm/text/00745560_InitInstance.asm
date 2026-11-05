.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AppClassName:byte
extern RsGlobal:byte
extern __imp__AdjustWindowRect@12:byte
extern __imp__CreateWindowExA@48:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _InitInstance
.text segment byte public use32 'CODE'
_InitInstance:
sub esp, 010h
mov eax, dword ptr ds:[unk_c17044]
mov ecx, dword ptr ds:[unk_c17048]
push 0
push 0CF0000h
lea edx, [esp + 8]
push edx
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], ecx
call dword ptr ds:[__imp__AdjustWindowRect@12]
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
push 0
push eax
mov eax, dword ptr [esp + 0Ch]
push 0
push 0
sub ecx, eax
mov eax, dword ptr ds:[RsGlobal]
push ecx
sub edx, dword ptr [esp + 014h]
mov ecx, dword ptr ds:[AppClassName]
push edx
push 080000000h
push 080000000h
push 0CF0000h
push eax
push ecx
push 0
call dword ptr ds:[__imp__CreateWindowExA@48]
add esp, 010h
ret
db 090h
.text ends
end
