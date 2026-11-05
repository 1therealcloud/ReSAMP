.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferIndicesStored:byte
extern TempBufferVerticesStored:byte
extern TempVertexBuffer:byte
extern _RwEngineInstance:byte
extern _ZN13CBrightLights23RenderOutGeometryBufferEv:near
extern _ZN6CBirds13NumberOfBirdsE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _eh_handler_712810:near
extern _texCloudmasked:byte
extern fOne:byte
extern fZero:byte
extern sniperZoomValue:byte
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c54:byte
extern unk_858c98:byte
extern unk_858cb0:byte
extern unk_872828:byte
extern unk_8d5298:byte
extern unk_8d52b8:byte
extern unk_8d52d8:byte
extern unk_8d52f8:byte
extern unk_8d5370:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_c4b994:byte
extern unk_c4d95c:byte
extern unk_c4d960:byte
extern unk_c4d970:byte
extern unk_c4d974:byte
extern unk_c4d978:byte
extern unk_c4da78:byte
extern unk_c4da7c:byte
extern unk_c4da80:byte
extern unk_c4da90:byte
extern unk_c4da94:byte
extern unk_c4da98:byte
extern unk_c6a8b8:byte
extern unk_c6aa50:byte
public _ZN6CBirds6RenderEv
public loc_712860
public loc_71289f
public loc_7128bf
public loc_7128d1
public loc_7128ef
public loc_712985
public loc_7129a0
public loc_7129d1
public loc_712a03
public loc_712a26
public loc_712a44
public loc_712a47
public loc_712a6b
public loc_712a6e
public loc_712ab8
public loc_712abd
public loc_712b2e
public loc_712b3d
public loc_712b41
public loc_712b46
public loc_712b56
public loc_712b68
public loc_712b83
public loc_712b93
public loc_712ba6
public loc_712bc7
public def_712B4F
public loc_712d74
public loc_712d88
public loc_712e02
public jpt_712B4F
.text segment byte public use32 'CODE'
_ZN6CBirds6RenderEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_712810
push eax
mov eax, dword ptr ds:[_ZN6CBirds13NumberOfBirdsE]
mov dword ptr fs:[0], esp
sub esp, 0B4h
push ebp
xor ebp, ebp
cmp eax, ebp
db 0Fh,084h,0C7h,05h,00h,00h ; je 0x712e02
push ebx
mov bl, byte ptr [esp + 0Ah]
push esi
xor esi, esi
push edi
mov dword ptr ds:[TempBufferIndicesStored], ebp
mov dword ptr ds:[TempBufferVerticesStored], ebp
mov dword ptr [esp + 038h], esi
mov edi, offset unk_c6a8b8
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_712860:
mov al, byte ptr [edi + 037h]
test al, al
db 0Fh,084h,01Dh,05h,00h,00h ; je 0x712d88
mov dword ptr [esp + 094h], ebp
mov dword ptr [esp + 098h], ebp
mov eax, dword ptr [edi]
mov ecx, dword ptr [edi - 4]
mov edx, dword ptr [edi - 8]
push eax
push ecx
push edx
lea ecx, [esp + 060h]
mov dword ptr [esp + 0D8h], ebp
call near ptr _ZN7CMatrix12SetTranslateEfff
mov al, byte ptr [edi + 030h]
cmp al, 1
je short loc_71289f
cmp al, 2
jne short loc_7128ef
loc_71289f:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, dword ptr [edi + 024h]
add eax, esi
xor edx, edx
div ecx
test edx, edx
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
jge short loc_7128bf
fadd dword ptr ds:[unk_858c54]
loc_7128bf:
test ecx, ecx
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
jge short loc_7128d1
fadd dword ptr ds:[unk_858c54]
loc_7128d1:
fdivr dword ptr ds:[unk_872828]
fmulp st(1), st(0)
fsin
fmul dword ptr ds:[unk_858b1c]
fadd dword ptr [esp + 08Ch]
fstp dword ptr [esp + 08Ch]
loc_7128ef:
push 1
push ebp
lea ecx, [esp + 058h]
push ecx
lea edx, [esp + 0A8h]
push edx
lea eax, [esp + 0B0h]
push eax
lea ecx, [esp + 098h]
push ecx
call near ptr _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb
add esp, 018h
test al, al
db 0Fh,084h,055h,04h,00h,00h ; je 0x712d74
mov edx, dword ptr [edi + 01Ch]
mov dword ptr [esp + 03Ch], edx
fld dword ptr [esp + 03Ch]
mov eax, dword ptr [edi + 028h]
fcos
mov dword ptr [esp + 07Ch], eax
mov al, byte ptr [edi + 030h]
cmp al, 1
mov dword ptr [esp + 074h], 0
mov dword ptr [esp + 078h], 0
mov dword ptr [esp + 05Ch], 0
mov dword ptr [esp + 06Ch], 0
fmul dword ptr [edi + 028h]
fst dword ptr [esp + 054h]
fld dword ptr [esp + 03Ch]
fsin
fld st(0)
fmul dword ptr [edi + 028h]
fchs
fstp dword ptr [esp + 058h]
fmul dword ptr [edi + 028h]
fstp dword ptr [esp + 064h]
fstp dword ptr [esp + 068h]
je short loc_712985
cmp al, 2
db 0Fh,085h,0EFh,03h,00h,00h ; jne 0x712d74
loc_712985:
mov ecx, dword ptr ds:[TempBufferIndicesStored]
mov ebp, dword ptr ds:[TempBufferVerticesStored]
mov edx, offset unk_8d52f8
lea ecx, [ecx*2 + unk_c4b994]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7129a0:
xor eax, eax
mov ax, word ptr [edx]
add ax, bp
mov word ptr [ecx - 03Ch], ax
add edx, 4
add ecx, 2
add eax, 8
cmp edx, offset unk_8d5370
mov word ptr [ecx - 2], ax
jl short loc_7129a0
mov ecx, dword ptr [edi + 024h]
fild dword ptr [edi + 024h]
test ecx, ecx
jge short loc_7129d1
fadd dword ptr ds:[unk_858c54]
loc_7129d1:
mov ebp, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fdivr dword ptr ds:[unk_872828]
mov eax, 0AAAAAAABh
mul ecx
mov eax, edx
shr eax, 2
add eax, esi
add eax, ebp
xor edx, edx
div ecx
test edx, edx
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
jge short loc_712a03
fadd dword ptr ds:[unk_858c54]
loc_712a03:
fmul st(0), st(1)
xor edx, edx
lea eax, [esi + ebp*1]
div ecx
fsin
test edx, edx
mov dword ptr [esp + 018h], edx
fchs
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 018h]
jge short loc_712a26
fadd dword ptr ds:[unk_858c54]
loc_712a26:
fmulp st(1), st(0)
fsin
fchs
fld dword ptr ds:[fOne]
fcomp dword ptr [edi + 028h]
fnstsw ax
test ah, 041h
jne short loc_712a44
fld dword ptr ds:[fOne]
jmp short loc_712a47
loc_712a44:
fld dword ptr [edi + 028h]
loc_712a47:
fld dword ptr [esp + 014h]
fdiv st(0), st(1)
fstp dword ptr [esp + 014h]
fstp st(0)
fld dword ptr ds:[fOne]
fcomp dword ptr [edi + 028h]
fnstsw ax
test ah, 041h
jne short loc_712a6b
fld dword ptr ds:[fOne]
jmp short loc_712a6e
loc_712a6b:
fld dword ptr [edi + 028h]
loc_712a6e:
fdivp st(1), st(0)
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
fld dword ptr [esp + 014h]
fcos
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 014h]
fsin
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 014h]
fld st(0)
fcos
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 044h]
fsin
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 048h]
je short loc_712ab8
add eax, 030h
jmp short loc_712abd
loc_712ab8:
mov eax, offset unk_b6f02c
loc_712abd:
fld dword ptr [edi]
mov ebp, 0FFh
fsub dword ptr [eax + 8]
fld dword ptr [edi - 4]
fsub dword ptr [eax + 4]
fld dword ptr [edi - 8]
fsub dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fsqrt
fld dword ptr [edi + 02Ch]
fmul dword ptr ds:[unk_858cb0]
fld st(1)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_712b3d
fxch st(1)
fsub st(0), st(1)
fld dword ptr [edi + 02Ch]
fmul dword ptr ds:[unk_858c24]
fdivp st(1), st(0)
fsubr dword ptr ds:[fOne]
fxch st(1)
fstp st(0)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_712b2e
fstp st(0)
fld dword ptr ds:[fZero]
loc_712b2e:
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
mov ebp, eax
jmp short loc_712b41
loc_712b3d:
fstp st(0)
fstp st(0)
loc_712b41:
xor esi, esi
shl ebp, 8
loc_712b46:
cmp esi, 7
db 0Fh,087h,080h,00h,00h,00h ; ja 0x712bcf
db 0FFh,024h,0B5h,018h,02Eh,071h,00h ; jmp dword ptr [esi*4 + 0x712e18]
loc_712b56:
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 024h], 0
jmp short loc_712b93
loc_712b68:
mov bl, byte ptr [edi + 031h]
mov al, byte ptr [edi + 032h]
mov cl, byte ptr [edi + 033h]
mov dword ptr [esp + 01Ch], 03DCCCCCDh
mov dword ptr [esp + 024h], 0
jmp short loc_712bc7
loc_712b83:
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 024h], eax
loc_712b93:
mov cl, byte ptr [edi + 032h]
mov dl, byte ptr [edi + 033h]
mov bl, byte ptr [edi + 031h]
mov byte ptr [esp + 013h], cl
mov byte ptr [esp + 012h], dl
jmp short def_712B4F
loc_712ba6:
fld dword ptr [esp + 044h]
mov bl, byte ptr [edi + 034h]
fadd dword ptr [esp + 034h]
mov al, byte ptr [edi + 035h]
mov cl, byte ptr [edi + 036h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 048h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 024h]
loc_712bc7:
mov byte ptr [esp + 013h], al
mov byte ptr [esp + 012h], cl
def_712B4F:
fld dword ptr [esi*4 + unk_8d52d8]
lea edx, [esp + 01Ch]
push edx
fstp dword ptr [esp + 024h]
lea eax, [esp + 058h]
push eax
lea ecx, [esp + 0C0h]
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 028h]
mov ecx, dword ptr [eax + 4]
fchs
mov edx, dword ptr [eax]
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [eax + 8]
fstp dword ptr [esp + 028h]
mov eax, dword ptr ds:[TempBufferVerticesStored]
movzx ecx, bl
movzx ebx, byte ptr [esp + 01Eh]
mov dword ptr [esp + 058h], ecx
or ecx, ebp
mov dword ptr [esp + 03Ch], edx
movzx edx, byte ptr [esp + 01Fh]
shl ecx, 8
or ecx, edx
add eax, esi
shl ecx, 8
or ecx, ebx
lea eax, [eax + eax*8]
shl eax, 2
mov dword ptr [eax + unk_c4d970], ecx
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + TempVertexBuffer], ecx
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [esp + 04Ch], edx
mov edx, dword ptr [esp + 038h]
mov dword ptr [eax + unk_c4d95c], edx
mov edx, dword ptr [esi*4 + unk_8d52b8]
mov dword ptr [eax + unk_c4d960], ecx
mov ecx, dword ptr [esi*4 + unk_8d5298]
mov dword ptr [eax + unk_c4d974], edx
mov dword ptr [eax + unk_c4d978], ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 064h]
push eax
lea ecx, [esp + 0C0h]
push ecx
mov dword ptr [esp + 030h], ebx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
fild dword ptr [esp + 064h]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 040h], edx
mov edx, dword ptr [eax + 8]
fmul dword ptr ds:[unk_858c98]
add esp, 018h
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 030h], edx
call near ptr __ftol2
fild dword ptr [esp + 040h]
mov bl, al
fmul dword ptr ds:[unk_858c98]
call near ptr __ftol2
fild dword ptr [esp + 018h]
mov byte ptr [esp + 013h], al
fmul dword ptr ds:[unk_858c98]
call near ptr __ftol2
movzx edx, byte ptr [esp + 013h]
mov byte ptr [esp + 012h], al
mov eax, dword ptr ds:[TempBufferVerticesStored]
movzx ecx, bl
or ecx, ebp
add eax, esi
shl ecx, 8
lea eax, [eax + eax*8]
or ecx, edx
movzx edx, byte ptr [esp + 012h]
shl eax, 2
shl ecx, 8
or ecx, edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [eax + unk_c4da90], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + unk_c4da78], ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + unk_c4da7c], edx
mov edx, dword ptr [esi*4 + unk_8d52b8]
mov dword ptr [eax + unk_c4da80], ecx
mov ecx, dword ptr [esi*4 + unk_8d5298]
inc esi
cmp esi, 8
mov dword ptr [eax + unk_c4da94], edx
mov dword ptr [eax + unk_c4da98], ecx
db 0Fh,08Ch,0F4h,0FDh,0FFh,0FFh ; jl 0x712b46
mov ecx, dword ptr ds:[TempBufferIndicesStored]
mov eax, dword ptr ds:[TempBufferVerticesStored]
mov esi, dword ptr [esp + 038h]
add ecx, 03Ch
add eax, 010h
mov dword ptr ds:[TempBufferIndicesStored], ecx
mov dword ptr ds:[TempBufferVerticesStored], eax
xor ebp, ebp
loc_712d74:
lea ecx, [esp + 054h]
mov dword ptr [esp + 0CCh], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_712d88:
add edi, 044h
add esi, 064h
cmp edi, offset unk_c6aa50
mov dword ptr [esp + 038h], esi
db 0Fh,08Ch,0C2h,0FAh,0FFh,0FFh ; jl 0x712860
cmp dword ptr ds:[TempBufferIndicesStored], ebp
pop edi
pop esi
pop ebx
je short loc_712e02
mov edx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 3
push 2
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ebp
push 0Eh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_texCloudmasked]
mov edx, dword ptr [ecx]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 1
call dword ptr [eax + 020h]
add esp, 030h
call near ptr _ZN13CBrightLights23RenderOutGeometryBufferEv
loc_712e02:
mov ecx, dword ptr [esp + 0B8h]
pop ebp
mov dword ptr fs:[0], ecx
add esp, 0C0h
ret
jpt_712B4F:
dd offset loc_712b56
db 056h,02Bh,071h,00h,083h,02Bh,071h,00h,083h,02Bh,071h,00h,0A6h,02Bh,071h,00h
db 0A6h,02Bh,071h,00h,068h,02Bh,071h,00h,056h,02Bh,071h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
