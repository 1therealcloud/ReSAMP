.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CPreProcessor@D3DXShader@@IAAXPBDZZ:near
extern ?Production@CPreProcessor@D3DXShader@@IAEXII@Z:near
extern ?Token@CPreProcessor@D3DXShader@@IAEHXZ:near
extern ?d3dxtok_check@D3DXShader@@3PAFA:byte
extern ?d3dxtok_defred@D3DXShader@@3PAFA:byte
extern ?d3dxtok_dgoto@D3DXShader@@3PAFA:byte
extern ?d3dxtok_gindex@D3DXShader@@3PAFA:byte
extern ?d3dxtok_len@D3DXShader@@3PAFA:byte
extern ?d3dxtok_lhs@D3DXShader@@3PAFA:byte
extern ?d3dxtok_rindex@D3DXShader@@3PAFA:byte
extern ?d3dxtok_sindex@D3DXShader@@3PAFA:byte
extern ?d3dxtok_table@D3DXShader@@3PAFA:byte
extern aSyntaxError:byte
extern aYaccStackOverf:byte
extern unk_c94c80:byte
extern unk_c95450:byte
extern unk_c95836:byte
extern unk_c95838:byte
extern unk_c9583c:byte
extern unk_c95840:byte
extern unk_c95844:byte
extern unk_c95848:byte
extern unk_c9584c:byte
extern unk_c95850:byte
extern unk_c95858:byte
public ?d3dxtok_parse@D3DXShader@@YGHXZ
public loc_76da20
public loc_76da28
public loc_76da57
public loc_76dad2
public loc_76dad7
public loc_76db0f
public loc_76db40
public loc_76db49
public loc_76db52
public loc_76db5a
public loc_76db62
public loc_76db6b
public loc_76db74
public loc_76db7d
public loc_76db86
public loc_76db8f
public loc_76db98
public loc_76dba1
public loc_76dbaa
public loc_76dbb3
public loc_76dbbc
public loc_76dbc5
public loc_76dbce
public loc_76dbd7
public loc_76dbe0
public loc_76dbe9
public loc_76dbf2
public loc_76dbfb
public loc_76dc04
public loc_76dc0d
public loc_76dc13
public loc_76dc18
public loc_76dc1d
public loc_76dc23
public loc_76dc28
public loc_76dc2d
public loc_76dc33
public loc_76dc38
public loc_76dc3d
public loc_76dc42
public loc_76dc47
public loc_76dc4d
public loc_76dc52
public loc_76dc57
public loc_76dc5d
public loc_76dc62
public loc_76dc68
public loc_76dc6d
public loc_76dc73
public loc_76dc79
public loc_76dc7f
public loc_76dc85
public loc_76dc8b
public loc_76dc8f
public loc_76dc9a
public loc_76dd08
public loc_76dd15
public loc_76dd45
public loc_76dd4c
public loc_76dd6b
public loc_76dd91
public loc_76ddb1
public loc_76ddd2
public loc_76ddeb
public loc_76de0b
public loc_76de24
public loc_76de2d
public loc_76de3f
public loc_76de42
public loc_76de47
.text segment byte public use32 'CODE'
?d3dxtok_parse@D3DXShader@@YGHXZ:
push ebx
push ebp
push esi
push edi
xor esi, esi
push 2
mov dword ptr ds:[unk_c95850], esi
mov dword ptr ds:[unk_c9584c], esi
mov dword ptr ds:[unk_c95844], offset unk_c95450
mov dword ptr ds:[unk_c95840], offset unk_c94c80
mov word ptr ds:[unk_c95450], si
pop ebp
loc_76da20:
or eax, 0FFFFFFFFh
mov dword ptr ds:[unk_c95848], eax
loc_76da28:
movsx ecx, word ptr [esi*2 + ?d3dxtok_defred@D3DXShader@@3PAFA]
test ecx, ecx
jne near ptr loc_76db0f
test eax, eax
jge short loc_76da57
mov ecx, dword ptr ds:[unk_c95858]
call near ptr ?Token@CPreProcessor@D3DXShader@@IAEHXZ
test eax, eax
mov dword ptr ds:[unk_c95848], eax
jge short loc_76da57
xor eax, eax
mov dword ptr ds:[unk_c95848], eax
loc_76da57:
movsx ecx, word ptr [esi*2 + ?d3dxtok_sindex@D3DXShader@@3PAFA]
test ecx, ecx
je short loc_76dad2
add ecx, eax
js short loc_76dad2
mov edi, 0171h
cmp ecx, edi
jg short loc_76dad7
add ecx, ecx
movsx edx, word ptr [ecx + ?d3dxtok_check@D3DXShader@@3PAFA]
cmp edx, eax
jne short loc_76dad7
mov eax, dword ptr ds:[unk_c95844]
cmp eax, offset unk_c95836
db 0Fh,083h,0A0h,03h,00h,00h ; jae 0x76de2d
movsx esi, word ptr [ecx + ?d3dxtok_table@D3DXShader@@3PAFA]
add eax, ebp
mov dword ptr ds:[unk_c95844], eax
mov word ptr [eax], si
add dword ptr ds:[unk_c95840], 4
mov eax, dword ptr ds:[unk_c95838]
mov ecx, dword ptr ds:[unk_c95840]
mov dword ptr [ecx], eax
or eax, 0FFFFFFFFh
cmp dword ptr ds:[unk_c9584c], 0
mov dword ptr ds:[unk_c95848], eax
jle near ptr loc_76da28
dec dword ptr ds:[unk_c9584c]
jmp near ptr loc_76da28
loc_76dad2:
mov edi, 0171h
loc_76dad7:
movsx ecx, word ptr [esi*2 + ?d3dxtok_rindex@D3DXShader@@3PAFA]
test ecx, ecx
db 0Fh,084h,084h,02h,00h,00h ; je 0x76dd6b
add ecx, eax
db 0Fh,088h,07Ch,02h,00h,00h ; js 0x76dd6b
cmp ecx, edi
db 0Fh,08Fh,074h,02h,00h,00h ; jg 0x76dd6b
add ecx, ecx
movsx edx, word ptr [ecx + ?d3dxtok_check@D3DXShader@@3PAFA]
cmp edx, eax
db 0Fh,085h,063h,02h,00h,00h ; jne 0x76dd6b
movsx ecx, word ptr [ecx + ?d3dxtok_table@D3DXShader@@3PAFA]
loc_76db0f:
mov eax, dword ptr ds:[unk_c95840]
lea edi, [ecx + ecx*1]
movsx esi, word ptr [edi + ?d3dxtok_len@D3DXShader@@3PAFA]
mov ebx, esi
shl ebx, 2
sub eax, ebx
mov eax, dword ptr [eax + 4]
mov dword ptr ds:[unk_c9583c], eax
lea eax, [ecx - 1]
cmp eax, 02Eh
db 0Fh,087h,061h,01h,00h,00h ; ja 0x76dc9a
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x76de47]
dd offset loc_76de47
loc_76db40:
push 1
push 0
jmp near ptr loc_76dc8f
loc_76db49:
push 1
push 1
jmp near ptr loc_76dc8f
loc_76db52:
push 1
push ebp
jmp near ptr loc_76dc8f
loc_76db5a:
push ebp
push 3
jmp near ptr loc_76dc8f
loc_76db62:
push 0
push 4
jmp near ptr loc_76dc8f
loc_76db6b:
push 0
push 5
jmp near ptr loc_76dc8f
loc_76db74:
push 1
push 6
jmp near ptr loc_76dc8f
loc_76db7d:
push 1
push 7
jmp near ptr loc_76dc8f
loc_76db86:
push 1
push 8
jmp near ptr loc_76dc8f
loc_76db8f:
push 1
push 9
jmp near ptr loc_76dc8f
loc_76db98:
push 0
push 0Ah
jmp near ptr loc_76dc8f
loc_76dba1:
push 0
push 0Bh
jmp near ptr loc_76dc8f
loc_76dbaa:
push 0
push 0Ch
jmp near ptr loc_76dc8f
loc_76dbb3:
push 0
push 0Dh
jmp near ptr loc_76dc8f
loc_76dbbc:
push 0
push 0Eh
jmp near ptr loc_76dc8f
loc_76dbc5:
push 1
push 0Fh
jmp near ptr loc_76dc8f
loc_76dbce:
push 1
push 010h
jmp near ptr loc_76dc8f
loc_76dbd7:
push 1
push 011h
jmp near ptr loc_76dc8f
loc_76dbe0:
push 1
push 012h
jmp near ptr loc_76dc8f
loc_76dbe9:
push 1
push 013h
jmp near ptr loc_76dc8f
loc_76dbf2:
push 1
push 014h
jmp near ptr loc_76dc8f
loc_76dbfb:
push 1
push 015h
jmp near ptr loc_76dc8f
loc_76dc04:
push 1
push 016h
jmp near ptr loc_76dc8f
loc_76dc0d:
push 1
push 017h
jmp short loc_76dc8f
loc_76dc13:
push ebp
push 018h
jmp short loc_76dc8f
loc_76dc18:
push ebp
push 019h
jmp short loc_76dc8f
loc_76dc1d:
push 1
push 01Ah
jmp short loc_76dc8f
loc_76dc23:
push ebp
push 01Bh
jmp short loc_76dc8f
loc_76dc28:
push ebp
push 01Ch
jmp short loc_76dc8f
loc_76dc2d:
push 1
push 01Dh
jmp short loc_76dc8f
loc_76dc33:
push ebp
push 01Eh
jmp short loc_76dc8f
loc_76dc38:
push ebp
push 01Fh
jmp short loc_76dc8f
loc_76dc3d:
push ebp
push 020h
jmp short loc_76dc8f
loc_76dc42:
push ebp
push 021h
jmp short loc_76dc8f
loc_76dc47:
push 1
push 022h
jmp short loc_76dc8f
loc_76dc4d:
push ebp
push 023h
jmp short loc_76dc8f
loc_76dc52:
push ebp
push 024h
jmp short loc_76dc8f
loc_76dc57:
push 1
push 025h
jmp short loc_76dc8f
loc_76dc5d:
push ebp
push 026h
jmp short loc_76dc8f
loc_76dc62:
push 1
push 027h
jmp short loc_76dc8f
loc_76dc68:
push ebp
push 028h
jmp short loc_76dc8f
loc_76dc6d:
push 1
push 029h
jmp short loc_76dc8f
loc_76dc73:
push 3
push 02Ah
jmp short loc_76dc8f
loc_76dc79:
push 1
push 02Bh
jmp short loc_76dc8f
loc_76dc7f:
push 0
push 02Ch
jmp short loc_76dc8f
loc_76dc85:
push 0
push 02Dh
jmp short loc_76dc8f
loc_76dc8b:
push 0
push 02Eh
loc_76dc8f:
mov ecx, dword ptr ds:[unk_c95858]
call near ptr ?Production@CPreProcessor@D3DXShader@@IAEXII@Z
loc_76dc9a:
mov eax, dword ptr ds:[unk_c95844]
movsx edx, word ptr [edi + ?d3dxtok_lhs@D3DXShader@@3PAFA]
neg esi
lea eax, [eax + esi*2]
mov dword ptr ds:[unk_c95844], eax
movsx ecx, word ptr [eax]
sub dword ptr ds:[unk_c95840], ebx
test ecx, ecx
jne short loc_76dd15
test edx, edx
jne short loc_76dd15
add eax, ebp
push 0Fh
mov dword ptr ds:[unk_c95844], eax
pop esi
mov word ptr [eax], si
add dword ptr ds:[unk_c95840], 4
mov eax, dword ptr ds:[unk_c9583c]
mov ecx, dword ptr ds:[unk_c95840]
mov dword ptr [ecx], eax
mov eax, dword ptr ds:[unk_c95848]
test eax, eax
jge short loc_76dd08
mov ecx, dword ptr ds:[unk_c95858]
call near ptr ?Token@CPreProcessor@D3DXShader@@IAEHXZ
test eax, eax
mov dword ptr ds:[unk_c95848], eax
jge short loc_76dd08
xor eax, eax
mov dword ptr ds:[unk_c95848], eax
test eax, eax
loc_76dd08:
db 0Fh,085h,01Ah,0FDh,0FFh,0FFh ; jne 0x76da28
xor eax, eax
jmp near ptr loc_76de42
loc_76dd15:
lea esi, [edx + edx*1]
movsx edx, word ptr [esi + ?d3dxtok_gindex@D3DXShader@@3PAFA]
test edx, edx
je short loc_76dd45
add edx, ecx
js short loc_76dd45
cmp edx, 0171h
jg short loc_76dd45
add edx, edx
movsx edi, word ptr [edx + ?d3dxtok_check@D3DXShader@@3PAFA]
cmp edi, ecx
jne short loc_76dd45
movsx esi, word ptr [edx + ?d3dxtok_table@D3DXShader@@3PAFA]
jmp short loc_76dd4c
loc_76dd45:
movsx esi, word ptr [esi + ?d3dxtok_dgoto@D3DXShader@@3PAFA]
loc_76dd4c:
cmp eax, offset unk_c95836
jae near ptr loc_76de2d
add eax, ebp
mov dword ptr ds:[unk_c95844], eax
mov word ptr [eax], si
mov eax, dword ptr ds:[unk_c9583c]
jmp near ptr loc_76de0b
loc_76dd6b:
cmp dword ptr ds:[unk_c9584c], 0
jne short loc_76dd91
push offset aSyntaxError
push dword ptr ds:[unk_c95858]
call near ptr ?Error@CPreProcessor@D3DXShader@@IAAXPBDZZ
inc dword ptr ds:[unk_c95850]
mov eax, dword ptr ds:[unk_c95848]
pop ecx
pop ecx
loc_76dd91:
push 3
pop ecx
cmp dword ptr ds:[unk_c9584c], ecx
jge near ptr loc_76de24
mov dword ptr ds:[unk_c9584c], ecx
mov ecx, dword ptr ds:[unk_c95844]
mov edx, 0100h
loc_76ddb1:
movsx eax, word ptr [ecx]
movsx eax, word ptr [eax*2 + ?d3dxtok_sindex@D3DXShader@@3PAFA]
test eax, eax
je short loc_76ddd2
add eax, edx
js short loc_76ddd2
cmp eax, edi
jg short loc_76ddd2
cmp word ptr [eax*2 + ?d3dxtok_check@D3DXShader@@3PAFA], dx
je short loc_76ddeb
loc_76ddd2:
cmp ecx, offset unk_c95450
jbe short loc_76de3f
sub ecx, ebp
sub dword ptr ds:[unk_c95840], 4
mov dword ptr ds:[unk_c95844], ecx
jmp short loc_76ddb1
loc_76ddeb:
cmp ecx, offset unk_c95836
jae short loc_76de2d
movsx esi, word ptr [eax*2 + ?d3dxtok_table@D3DXShader@@3PAFA]
add ecx, ebp
mov dword ptr ds:[unk_c95844], ecx
mov word ptr [ecx], si
mov eax, dword ptr ds:[unk_c95838]
loc_76de0b:
add dword ptr ds:[unk_c95840], 4
mov ecx, dword ptr ds:[unk_c95840]
mov dword ptr [ecx], eax
mov eax, dword ptr ds:[unk_c95848]
db 0E9h,04h,0FCh,0FFh,0FFh ; jmp 0x76da28
loc_76de24:
test eax, eax
je short loc_76de3f
db 0E9h,0F3h,0FBh,0FFh,0FFh ; jmp 0x76da20
loc_76de2d:
push offset aYaccStackOverf
push dword ptr ds:[unk_c95858]
call near ptr ?Error@CPreProcessor@D3DXShader@@IAAXPBDZZ
pop ecx
pop ecx
loc_76de3f:
xor eax, eax
inc eax
loc_76de42:
pop edi
pop esi
pop ebp
pop ebx
ret
loc_76de47:
dd offset loc_76db40
dd offset loc_76db49
dd offset loc_76db52
dd offset loc_76db5a
dd offset loc_76db62
dd offset loc_76db6b
dd offset loc_76db74
dd offset loc_76db7d
dd offset loc_76db86
dd offset loc_76db8f
dd offset loc_76db98
dd offset loc_76dba1
dd offset loc_76dbaa
dd offset loc_76dbb3
dd offset loc_76dbbc
dd offset loc_76dbc5
dd offset loc_76dbce
dd offset loc_76dbd7
dd offset loc_76dbe0
dd offset loc_76dbe9
dd offset loc_76dbf2
dd offset loc_76dbfb
dd offset loc_76dc04
dd offset loc_76dc0d
dd offset loc_76dc13
dd offset loc_76dc18
dd offset loc_76dc1d
dd offset loc_76dc23
dd offset loc_76dc28
dd offset loc_76dc2d
dd offset loc_76dc33
dd offset loc_76dc38
dd offset loc_76dc3d
dd offset loc_76dc42
dd offset loc_76dc47
dd offset loc_76dc4d
dd offset loc_76dc52
dd offset loc_76dc57
dd offset loc_76dc5d
dd offset loc_76dc62
dd offset loc_76dc68
dd offset loc_76dc6d
dd offset loc_76dc73
dd offset loc_76dc79
dd offset loc_76dc7f
dd offset loc_76dc85
dd offset loc_76dc8b
.text ends
end
