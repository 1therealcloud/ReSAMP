.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _VectorMultPoint:near
extern _VectorMultPoints:near
extern _VectorMultVector:near
extern _VectorMultVectors:near
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_85a310:byte
extern unk_c97934:byte
extern unk_c97938:byte
public __rwVectorOpen
public loc_7edf2f
public loc_7edf39
public loc_7edf75
public loc_7ee004
public loc_7ee00e
public loc_7ee050
.text segment byte public use32 'CODE'
__rwVectorOpen:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr ds:[unk_c97934], eax
sub esp, 8
mov dword ptr [ecx + eax*1 + 8], offset _VectorMultPoint
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c97934]
push 040401h
push 04000h
mov dword ptr [edx + eax*1 + 0Ch], offset _VectorMultPoints
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97934]
mov dword ptr [ecx + edx*1 + 010h], offset _VectorMultVector
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97934]
mov dword ptr [eax + ecx*1 + 014h], offset _VectorMultVectors
mov edx, dword ptr ds:[_RwEngineInstance]
call dword ptr [edx + 0134h]
add esp, 8
test eax, eax
jne short loc_7edf2f
push 04000h
push 080000013h
mov dword ptr [esp + 8], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 0Ch], eax
lea eax, [esp + 8]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
add esp, 8
ret
loc_7edf2f:
db 0C7h,044h,024h,00h,00h,00h,080h,03Fh ; mov dword ptr [esp], 0x3f800000
xor ecx, ecx
loc_7edf39:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsqrt
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
sub edx, 01FC00000h
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + ecx*4 + 02000h], edx
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
add edx, 01000h
inc ecx
cmp ecx, 0800h
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
jb short loc_7edf39
xor ecx, ecx
loc_7edf75:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsqrt
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
sub edx, 020000000h
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + ecx*4], edx
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
add edx, 01000h
inc ecx
cmp ecx, 0800h
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
jb short loc_7edf75
mov ecx, dword ptr ds:[unk_c97934]
mov edx, dword ptr ds:[_RwEngineInstance]
push 040401h
push 04000h
mov dword ptr [edx + ecx*1], eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0134h]
add esp, 8
test eax, eax
jne short loc_7ee004
push 04000h
push 080000013h
mov dword ptr [esp + 8], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 8]
mov dword ptr [esp + 0Ch], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
add esp, 8
ret
loc_7ee004:
db 0C7h,044h,024h,00h,00h,00h,080h,03Fh ; mov dword ptr [esp], 0x3f800000
xor ecx, ecx
loc_7ee00e:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsqrt
fdivr qword ptr ds:[unk_85a310]
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
sub edx, 020000000h
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + ecx*4 + 02000h], edx
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
add edx, 01000h
inc ecx
cmp ecx, 0800h
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
jb short loc_7ee00e
xor ecx, ecx
loc_7ee050:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsqrt
fdivr qword ptr ds:[unk_85a310]
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
sub edx, 01FC00000h
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + ecx*4], edx
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
add edx, 01000h
inc ecx
cmp ecx, 0800h
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
jb short loc_7ee050
mov ecx, dword ptr ds:[unk_c97934]
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [edx + ecx*1 + 4], eax
mov eax, dword ptr ds:[unk_c97938]
inc eax
mov dword ptr ds:[unk_c97938], eax
mov eax, dword ptr [esp + 0Ch]
add esp, 8
ret
db 090h
.text ends
end
