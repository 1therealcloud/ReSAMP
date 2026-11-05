.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr4ReadEiPci:near
public _ZN19CMissionTextOffsets4LoadEjiPji
public loc_69f6a3
public loc_69f6b0
public loc_69f6c0
public loc_69f6e8
public loc_69f734
.text segment byte public use32 'CODE'
_ZN19CMissionTextOffsets4LoadEjiPji:
sub esp, 0Ch
mov eax, 0AAAAAAABh
mul dword ptr [esp + 010h]
shr edx, 3
xor eax, eax
cmp edx, eax
mov dword ptr [esp + 8], ecx
mov dword ptr [esp + 4], edx
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
jbe near ptr loc_69f734
push ebx
push ebp
mov ebp, dword ptr [esp + 01Ch]
push esi
mov esi, dword ptr [esp + 024h]
push edi
jmp short loc_69f6b0
loc_69f6a3:
mov ecx, dword ptr [esp + 018h]
jmp short loc_69f6b0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_69f6b0:
lea eax, [eax + eax*2]
lea edi, [ecx + eax*4]
mov dword ptr [esp + 024h], edi
mov ebx, 8
nop
loc_69f6c0:
push 1
lea ecx, [esp + 024h]
push ecx
push ebp
call near ptr _ZN8CFileMgr4ReadEiPci
mov dl, byte ptr [esp + 02Ch]
mov byte ptr [edi], dl
mov edx, dword ptr [esi]
add esp, 0Ch
inc edx
inc edi
dec ebx
mov dword ptr [esi], edx
jne short loc_69f6c0
lea edi, [esp + 028h]
mov ebx, 4
loc_69f6e8:
push 1
push edi
push ebp
call near ptr _ZN8CFileMgr4ReadEiPci
mov edx, dword ptr [esi]
add esp, 0Ch
inc edx
inc edi
dec ebx
mov dword ptr [esi], edx
jne short loc_69f6e8
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
inc eax
mov dword ptr [esp + 010h], eax
movzx eax, ax
cmp eax, ecx
jb short loc_69f6a3
mov eax, dword ptr [esp + 018h]
pop edi
pop esi
mov dx, cx
pop ebp
mov word ptr [eax + 0960h], dx
pop ebx
add esp, 0Ch
ret 010h
loc_69f734:
mov word ptr [ecx + 0960h], dx
add esp, 0Ch
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
