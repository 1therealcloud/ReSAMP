.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern fOne:byte
extern g_blendDist_:byte
extern unk_858b8c:byte
extern unk_858c80:byte
extern unk_85f0a0:byte
public sub_515bd0
public loc_515c37
public loc_515c6c
public loc_515c7c
public loc_515ca2
public loc_515ca5
public loc_515d3f
public loc_515d49
.text segment byte public use32 'CODE'
sub_515bd0:
sub esp, 048h
push esi
mov esi, ecx
movzx eax, byte ptr [esi + 059h]
imul eax, eax, 0238h
mov ax, word ptr [eax + esi*1 + 0180h]
db 066h,03Dh,010h,00h ; cmp ax, 0x10
push edi
je short loc_515c37
db 066h,03Dh,07h,00h ; cmp ax, 7
je short loc_515c37
db 066h,03Dh,027h,00h ; cmp ax, 0x27
je short loc_515c37
db 066h,03Dh,028h,00h ; cmp ax, 0x28
je short loc_515c37
db 066h,03Dh,034h,00h ; cmp ax, 0x34
je short loc_515c37
db 066h,03Dh,02Ah,00h ; cmp ax, 0x2a
je short loc_515c37
db 066h,03Dh,02Bh,00h ; cmp ax, 0x2b
je short loc_515c37
db 066h,03Dh,029h,00h ; cmp ax, 0x29
je short loc_515c37
db 066h,03Dh,02Dh,00h ; cmp ax, 0x2d
je short loc_515c37
db 066h,03Dh,02Eh,00h ; cmp ax, 0x2e
je short loc_515c37
db 066h,03Dh,022h,00h ; cmp ax, 0x22
je short loc_515c37
db 066h,03Dh,08h,00h ; cmp ax, 8
je short loc_515c37
db 066h,03Dh,033h,00h ; cmp ax, 0x33
jne short loc_515c7c
loc_515c37:
mov ecx, dword ptr [esi + 0958h]
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 3
jne short loc_515c7c
fld dword ptr [esi + 0984h]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esi + 0988h]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esi + 098Ch]
fmul dword ptr ds:[unk_858b8c]
loc_515c6c:
mov eax, dword ptr [esi + 014h]
test eax, eax
fstp dword ptr [esp + 014h]
je short loc_515ca2
add eax, 030h
jmp short loc_515ca5
loc_515c7c:
fld dword ptr [esi + 0984h]
fmul dword ptr ds:[unk_858c80]
fld dword ptr [esi + 0988h]
fmul dword ptr ds:[unk_858c80]
fld dword ptr [esi + 098Ch]
fmul dword ptr ds:[unk_858c80]
jmp short loc_515c6c
loc_515ca2:
lea eax, [esi + 4]
loc_515ca5:
fxch st(1)
fadd dword ptr [eax]
fstp dword ptr [esp + 018h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 01Ch]
fadd dword ptr [eax + 8]
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 010h], ecx
xor edx, edx
mov ecx, 0Ch
div ecx
mov edi, edx
test di, di
jne short loc_515d49
fld dword ptr [esp + 014h]
mov edx, dword ptr [esi + 015Ch]
fadd dword ptr ds:[g_blendDist_]
push 0
push 0
push 1
push 0
push 0
push 0
push 1
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 044h]
push ecx
push ecx
mov dword ptr [esi + 0160h], edx
fstp dword ptr [esp]
lea edx, [esp + 034h]
push edx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_515d3f
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 014h]
fstp dword ptr [esi + 015Ch]
jmp short loc_515d49
loc_515d3f:
mov dword ptr [esi + 015Ch], 041A00000h
loc_515d49:
movsx eax, di
inc eax
mov dword ptr [esp + 8], eax
pop edi
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_85f0a0]
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fmul dword ptr [esi + 0160h]
fxch st(1)
fmul dword ptr [esi + 015Ch]
faddp st(1), st(0)
fstp dword ptr [esi + 0158h]
pop esi
add esp, 048h
ret
db 090h
.text ends
end
