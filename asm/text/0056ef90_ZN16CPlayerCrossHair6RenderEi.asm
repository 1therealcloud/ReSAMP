.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CSprite32RenderOneXLUSprite_Rotate_AspectEfffffhhhsffh:near
extern fOne:byte
extern g_blendDist_:byte
extern gpCoronaTexture:byte
extern unk_85862c:byte
extern unk_858b8c:byte
extern unk_858c54:byte
extern unk_858cc4:byte
extern unk_858fe4:byte
extern unk_859ab0:byte
extern unk_865034:byte
extern unk_8cdf1c:byte
extern unk_b9b8f8:byte
extern unk_b9b908:byte
extern unk_b9b920:byte
extern unk_b9b92c:byte
extern unk_b9b930:byte
extern unk_b9b948:byte
extern unk_b9b954:byte
extern unk_b9b958:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN16CPlayerCrossHair6RenderEi
public loc_56f018
public loc_56f027
public loc_56f040
public loc_56f097
public loc_56f0a0
public loc_56f0be
public loc_56f0e0
public loc_56f100
public loc_56f1f2
.text segment byte public use32 'CODE'
_ZN16CPlayerCrossHair6RenderEi:
sub esp, 018h
push esi
mov esi, ecx
cmp byte ptr [esi], 0
je near ptr loc_56f1f2
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push ebp
push edi
push 0
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 8
push 0Bh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[unk_8cdf1c]
mov eax, dword ptr [edx*4 + gpCoronaTexture]
mov ecx, dword ptr [eax]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 1
call dword ptr [edx + 020h]
mov eax, dword ptr [esp + 05Ch]
add esp, 030h
test eax, eax
je short loc_56f018
mov ebx, 032h
xor ebp, ebp
mov dword ptr [esp + 02Ch], 0FFh
jmp short loc_56f027
loc_56f018:
xor ebx, ebx
mov ebp, 0FFh
mov dword ptr [esp + 02Ch], 032h
loc_56f027:
lea ecx, [eax + eax*4]
shl ecx, 2
mov edx, offset unk_b9b92c
mov dword ptr [esp + 024h], ecx
mov eax, ecx
jmp short loc_56f040
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_56f040:
mov edi, dword ptr [eax + unk_b9b954]
mov dword ptr [eax + unk_b9b958], edi
mov edi, dword ptr [eax + unk_b9b92c]
mov dword ptr [eax + unk_b9b930], edi
mov edi, dword ptr [edx]
mov dword ptr [eax + unk_b9b908], edi
sub edx, 4
sub eax, 4
cmp edx, offset unk_b9b920
jge short loc_56f040
mov eax, dword ptr [esi + 4]
mov dword ptr [ecx + unk_b9b948], eax
mov edx, dword ptr [esi + 8]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + unk_b9b920], edx
mov dword ptr [ecx + unk_b9b8f8], eax
mov edi, ecx
mov dword ptr [esp + 020h], 5
jmp short loc_56f0a0
loc_56f097:
mov ecx, dword ptr [esp + 024h]
jmp short loc_56f0a0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_56f0a0:
mov ecx, dword ptr [ecx + unk_b9b8f8]
and ecx, 03FFh
test ecx, ecx
mov dword ptr [esp + 01Ch], ecx
fild dword ptr [esp + 01Ch]
jge short loc_56f0be
fadd dword ptr ds:[unk_858c54]
loc_56f0be:
fmul dword ptr ds:[unk_865034]
mov dword ptr [esp + 010h], 0
fsin
fmul dword ptr ds:[unk_858cc4]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 018h]
mov edi, edi
loc_56f0e0:
fild dword ptr [esp + 010h]
xor esi, esi
mov dword ptr [esp + 01Ch], esi
fmul dword ptr ds:[unk_85862c]
fadd dword ptr ds:[g_blendDist_]
fstp dword ptr [esp + 014h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_56f100:
fild dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 02Ch]
push 0FFh
push 0
fmul dword ptr ds:[unk_858fe4]
push 03C23D70Ah
push 0FFh
push edx
fadd dword ptr ds:[unk_859ab0]
push ebp
push ebx
push 041700000h
fld st(0)
push 041700000h
fcos
push 042C80000h
sub esp, 8
fmul dword ptr [esp + 044h]
fmul dword ptr [esp + 048h]
fld dword ptr [edi + unk_b9b920]
fadd dword ptr ds:[fOne]
fimul dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_858b8c]
faddp st(1), st(0)
fstp dword ptr [esp + 4]
fsin
fmul dword ptr [esp + 044h]
fmul dword ptr [esp + 048h]
fld dword ptr [edi + unk_b9b948]
fadd dword ptr ds:[fOne]
fimul dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_858b8c]
faddp st(1), st(0)
fstp dword ptr [esp]
call near ptr _ZN7CSprite32RenderOneXLUSprite_Rotate_AspectEfffffhhhsffh
add esp, 030h
inc esi
cmp esi, 4
mov dword ptr [esp + 01Ch], esi
jl near ptr loc_56f100
mov eax, dword ptr [esp + 010h]
inc eax
cmp eax, 3
mov dword ptr [esp + 010h], eax
jl near ptr loc_56f0e0
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 020h]
shr edx, 1
shr ebx, 1
shr ebp, 1
add edi, 4
dec eax
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 020h], eax
jne near ptr loc_56f097
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [ecx + 020h]
add esp, 010h
pop edi
pop ebp
pop ebx
loc_56f1f2:
pop esi
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
