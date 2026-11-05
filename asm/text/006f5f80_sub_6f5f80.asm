.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern fOne:byte
extern unk_858c48:byte
public sub_6f5f80
public loc_6f5f95
public loc_6f601a
.text segment byte public use32 'CODE'
sub_6f5f80:
sub esp, 03Ch
push esi
mov esi, ecx
mov al, byte ptr [esi + 9]
test al, al
je short loc_6f5f95
mov al, byte ptr [esi + 8]
pop esi
add esp, 03Ch
ret
loc_6f5f95:
movsx eax, word ptr [esi]
movsx ecx, word ptr [esi + 2]
movsx edx, word ptr [esi + 4]
mov dword ptr [esp + 4], eax
push 0
fild dword ptr [esp + 8]
push 0
mov dword ptr [esp + 0Ch], ecx
push 0
fmul dword ptr ds:[unk_858c48]
push 0
push 0
push 0
fstp dword ptr [esp + 020h]
push 1
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], edx
lea eax, [esp + 020h]
push eax
fmul dword ptr ds:[unk_858c48]
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 02Ch]
fstp dword ptr [esp + 030h]
push 0C47A0000h
fild dword ptr [esp + 02Ch]
push edx
fmul dword ptr ds:[unk_858c48]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 03Ch]
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_6f601a
mov al, byte ptr [esp + 039h]
mov byte ptr [esi + 8], al
mov byte ptr [esi + 9], 1
pop esi
add esp, 03Ch
ret
loc_6f601a:
mov al, 048h
pop esi
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
