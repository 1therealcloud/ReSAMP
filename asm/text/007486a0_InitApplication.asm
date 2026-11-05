.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AppClassName:byte
extern _MainWndProc:near
extern __imp_LoadCursorA:byte
extern __imp_LoadIconA:byte
extern __imp_RegisterClassA:byte
public _InitApplication
.text segment byte public use32 'CODE'
_InitApplication:
sub esp, 028h
push edi
push 064h
push esi
call dword ptr ds:[__imp_LoadIconA]
xor edi, edi
push 07F00h
push edi
mov dword ptr [esp + 0Ch], 02000h
mov dword ptr [esp + 010h], offset _MainWndProc
mov dword ptr [esp + 014h], edi
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 01Ch], esi
mov dword ptr [esp + 020h], eax
call dword ptr ds:[__imp_LoadCursorA]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr ds:[AppClassName]
lea ecx, [esp + 4]
push ecx
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 028h], edi
mov dword ptr [esp + 02Ch], eax
call dword ptr ds:[__imp_RegisterClassA]
movzx eax, ax
pop edi
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
