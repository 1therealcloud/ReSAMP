.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z13RwTextureReadPKcS0_:near
extern _Znwj:near
extern g_BreakablePlugin:byte
public _Z19BreakableStreamReadP8RwStreamiPvi
public loc_59d0a0
public loc_59d0b5
public loc_59d0bc
public loc_59d0d0
public loc_59d0da
public loc_59d0e6
public loc_59d0e8
.text segment byte public use32 'CODE'
_Z19BreakableStreamReadP8RwStreamiPvi:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr ds:[g_BreakablePlugin]
sub esp, 068h
push ebp
push esi
mov esi, dword ptr [esp + 074h]
lea ebp, [ecx + eax*1]
push 4
push ebp
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov eax, dword ptr [ebp]
add esp, 0Ch
test eax, eax
je near ptr loc_59d0e8
push ebx
push edi
push 034h
lea edx, [esp + 048h]
push edx
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
movzx eax, word ptr [esp + 054h]
lea ebx, [eax*8]
lea edx, [eax + eax*2]
shl eax, 2
mov dword ptr [esp + 090h], eax
movzx eax, word ptr [esp + 064h]
shl edx, 2
mov dword ptr [esp + 020h], edx
lea edx, [edx + ebx*1 + 034h]
lea ecx, [eax + eax*1]
lea esi, [eax + eax*2]
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 01Ch], ecx
movzx ecx, word ptr [esp + 070h]
mov dword ptr [esp + 024h], ebx
mov ebx, dword ptr [esp + 090h]
add edx, ebx
shl esi, 1
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 030h], esi
add esi, edx
mov edx, dword ptr [esp + 01Ch]
mov eax, ecx
shl eax, 5
add edx, esi
lea edi, [ecx + ecx*2]
mov dword ptr [esp + 038h], edx
add edx, eax
mov dword ptr [esp + 03Ch], eax
shl edi, 2
add eax, edx
mov dword ptr [esp + 048h], edi
add edi, eax
lea ecx, [edi + ecx*4]
push ecx
mov dword ptr [esp + 038h], esi
mov dword ptr [esp + 044h], edx
mov dword ptr [esp + 048h], eax
mov dword ptr [esp + 050h], edi
call near ptr _Znwj
mov ebx, eax
mov dword ptr [ebp], ebx
mov ecx, 0Dh
lea esi, [esp + 054h]
mov edi, ebx
rep movsd
mov edi, dword ptr [esp + 024h]
mov esi, dword ptr [esp + 08Ch]
lea eax, [ebx + 034h]
mov dword ptr [ebx + 8], eax
mov ecx, dword ptr [ebp]
mov edx, dword ptr [ecx + 8]
push edi
push edx
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 034h]
lea eax, [ebx + edi*1 + 034h]
mov dword ptr [ebx + 0Ch], eax
mov edx, dword ptr [ebp]
mov eax, dword ptr [edx + 0Ch]
push ecx
push eax
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 044h]
mov eax, dword ptr [esp + 0ACh]
lea edx, [ebx + ecx*1]
mov dword ptr [ebx + 010h], edx
mov ecx, dword ptr [ebp]
mov edx, dword ptr [ecx + 010h]
push eax
push edx
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov eax, dword ptr [esp + 054h]
mov edx, dword ptr [esp + 058h]
lea ecx, [ebx + eax*1]
mov dword ptr [ebx + 018h], ecx
mov eax, dword ptr [ebp]
mov ecx, dword ptr [eax + 018h]
push edx
push ecx
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov edx, dword ptr [esp + 068h]
mov ecx, dword ptr [esp + 050h]
lea eax, [ebx + edx*1]
mov dword ptr [ebx + 01Ch], eax
mov edx, dword ptr [ebp]
mov eax, dword ptr [edx + 01Ch]
add esp, 040h
push ecx
push eax
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 038h]
mov edi, dword ptr [esp + 03Ch]
lea edx, [ebx + ecx*1]
mov dword ptr [ebx + 028h], edx
mov eax, dword ptr [ebp]
mov ecx, dword ptr [eax + 028h]
push edi
push ecx
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov edx, dword ptr [esp + 04Ch]
lea eax, [ebx + edx*1]
mov dword ptr [ebx + 02Ch], eax
mov ecx, dword ptr [ebp]
mov edx, dword ptr [ecx + 02Ch]
push edi
push edx
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov eax, dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 060h]
lea ecx, [ebx + eax*1]
mov dword ptr [ebx + 030h], ecx
mov eax, dword ptr [ebp]
mov ecx, dword ptr [eax + 030h]
push edx
push ecx
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov edx, dword ptr [esp + 070h]
xor edi, edi
add esp, 030h
cmp word ptr [ebx + 020h], di
lea eax, [ebx + edx*1]
mov dword ptr [ebx + 024h], eax
jbe short loc_59d0e6
xor ebp, ebp
jmp short loc_59d0a0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_59d0a0:
mov ecx, dword ptr [ebx + 02Ch]
lea eax, [ecx + ebp*1]
cmp byte ptr [eax], 0
jne short loc_59d0b5
mov edx, dword ptr [ebx + 028h]
push 0
add edx, ebp
push edx
jmp short loc_59d0bc
loc_59d0b5:
push eax
mov eax, dword ptr [ebx + 028h]
add eax, ebp
push eax
loc_59d0bc:
call near ptr _Z13RwTextureReadPKcS0_
add esp, 8
test eax, eax
je short loc_59d0d0
mov ecx, dword ptr [ebx + 024h]
mov dword ptr [ecx + edi*4], eax
jmp short loc_59d0da
loc_59d0d0:
mov edx, dword ptr [ebx + 024h]
mov dword ptr [edx + edi*4], 0
loc_59d0da:
movzx eax, word ptr [ebx + 020h]
inc edi
add ebp, 020h
cmp edi, eax
jl short loc_59d0a0
loc_59d0e6:
pop edi
pop ebx
loc_59d0e8:
mov eax, esi
pop esi
pop ebp
add esp, 068h
ret
.text ends
end
