.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CAssembler@D3DXShader@@IAAXPBDZZ:near
extern ?Production@CAssembler@D3DXShader@@IAEXII@Z:near
extern ?Token@CAssembler@D3DXShader@@IAEHXZ:near
extern ?d3dxasm_check@D3DXShader@@3PAFA:byte
extern ?d3dxasm_defred@D3DXShader@@3PAFA:byte
extern ?d3dxasm_gindex@D3DXShader@@3PAFA:byte
extern ?d3dxasm_len@D3DXShader@@3PAFA:byte
extern ?d3dxasm_lhs@D3DXShader@@3PAFA:byte
extern ?d3dxasm_rindex@D3DXShader@@3PAFA:byte
extern ?d3dxasm_sindex@D3DXShader@@3PAFA:byte
extern ?d3dxasm_table@D3DXShader@@3PAFA:byte
extern aSyntaxError:byte
extern aYaccStackOverf:byte
extern unk_8d8188:byte
extern unk_c95860:byte
extern unk_c96030:byte
extern unk_c96416:byte
extern unk_c96418:byte
extern unk_c9641c:byte
extern unk_c96420:byte
extern unk_c96424:byte
extern unk_c96428:byte
extern unk_c9642c:byte
extern unk_c96430:byte
extern unk_c96438:byte
public ?d3dxasm_parse@D3DXShader@@YGHXZ
public loc_772615
public loc_77261a
public loc_772649
public loc_7726c3
public loc_7726c8
public loc_772700
public loc_772731
public loc_772738
public loc_772741
public loc_77274a
public loc_772753
public loc_77275c
public loc_772765
public loc_77276d
public loc_772776
public loc_77277f
public loc_772788
public loc_772791
public loc_77279a
public loc_7727a3
public loc_7727ac
public loc_7727b5
public loc_7727be
public loc_7727c7
public loc_7727d0
public loc_7727d9
public loc_7727e2
public loc_7727eb
public loc_7727f4
public loc_7727fd
public loc_772806
public loc_77280f
public loc_772818
public loc_772821
public loc_77282a
public loc_772833
public loc_77283c
public loc_772845
public loc_77284e
public loc_772857
public loc_772860
public loc_772869
public loc_772872
public loc_77287b
public loc_772880
public loc_772885
public loc_77288b
public loc_772891
public loc_772897
public loc_77289d
public loc_7728a3
public loc_7728a9
public loc_7728af
public loc_7728b5
public loc_7728bb
public loc_7728c0
public loc_7728c5
public loc_7728ca
public loc_7728cf
public loc_7728d4
public loc_7728d9
public loc_7728de
public loc_7728e3
public loc_7728e8
public loc_7728ed
public loc_7728f2
public loc_7728f7
public loc_7728fc
public loc_7728ff
public loc_77290a
public loc_772978
public loc_772985
public loc_7729b5
public loc_7729bc
public loc_7729db
public loc_772a00
public loc_772a20
public loc_772a41
public loc_772a5a
public loc_772a7a
public loc_772a93
public loc_772a9f
public loc_772ab1
public loc_772ab4
public loc_772ab9
.text segment byte public use32 'CODE'
?d3dxasm_parse@D3DXShader@@YGHXZ:
push ebx
push ebp
xor ebp, ebp
push esi
or eax, 0FFFFFFFFh
push edi
mov dword ptr ds:[unk_c96430], ebp
mov dword ptr ds:[unk_c9642c], ebp
mov dword ptr ds:[unk_c96424], offset unk_c96030
mov dword ptr ds:[unk_c96420], offset unk_c95860
xor esi, esi
mov word ptr ds:[unk_c96030], bp
loc_772615:
mov dword ptr ds:[unk_c96428], eax
loc_77261a:
movsx ecx, word ptr [esi*2 + ?d3dxasm_defred@D3DXShader@@3PAFA]
cmp ecx, ebp
jne near ptr loc_772700
cmp eax, ebp
jge short loc_772649
mov ecx, dword ptr ds:[unk_c96438]
call near ptr ?Token@CAssembler@D3DXShader@@IAEHXZ
cmp eax, ebp
mov dword ptr ds:[unk_c96428], eax
jge short loc_772649
xor eax, eax
mov dword ptr ds:[unk_c96428], eax
loc_772649:
movsx ecx, word ptr [esi*2 + ?d3dxasm_sindex@D3DXShader@@3PAFA]
cmp ecx, ebp
je short loc_7726c3
add ecx, eax
js short loc_7726c3
mov edi, 0127h
cmp ecx, edi
jg short loc_7726c8
add ecx, ecx
movsx edx, word ptr [ecx + ?d3dxasm_check@D3DXShader@@3PAFA]
cmp edx, eax
jne short loc_7726c8
mov eax, dword ptr ds:[unk_c96424]
cmp eax, offset unk_c96416
db 0Fh,083h,020h,04h,00h,00h ; jae 0x772a9f
movsx esi, word ptr [ecx + ?d3dxasm_table@D3DXShader@@3PAFA]
inc eax
inc eax
mov dword ptr ds:[unk_c96424], eax
mov word ptr [eax], si
add dword ptr ds:[unk_c96420], 4
mov eax, dword ptr ds:[unk_c96418]
mov ecx, dword ptr ds:[unk_c96420]
mov dword ptr [ecx], eax
or eax, 0FFFFFFFFh
cmp dword ptr ds:[unk_c9642c], ebp
mov dword ptr ds:[unk_c96428], eax
jle near ptr loc_77261a
dec dword ptr ds:[unk_c9642c]
jmp near ptr loc_77261a
loc_7726c3:
mov edi, 0127h
loc_7726c8:
movsx ecx, word ptr [esi*2 + ?d3dxasm_rindex@D3DXShader@@3PAFA]
cmp ecx, ebp
db 0Fh,084h,03h,03h,00h,00h ; je 0x7729db
add ecx, eax
db 0Fh,088h,0FBh,02h,00h,00h ; js 0x7729db
cmp ecx, edi
db 0Fh,08Fh,0F3h,02h,00h,00h ; jg 0x7729db
add ecx, ecx
movsx edx, word ptr [ecx + ?d3dxasm_check@D3DXShader@@3PAFA]
cmp edx, eax
db 0Fh,085h,0E2h,02h,00h,00h ; jne 0x7729db
movsx ecx, word ptr [ecx + ?d3dxasm_table@D3DXShader@@3PAFA]
loc_772700:
mov eax, dword ptr ds:[unk_c96420]
lea edi, [ecx + ecx*1]
movsx esi, word ptr [edi + ?d3dxasm_len@D3DXShader@@3PAFA]
mov ebx, esi
shl ebx, 2
sub eax, ebx
mov eax, dword ptr [eax + 4]
mov dword ptr ds:[unk_c9641c], eax
lea eax, [ecx - 1]
cmp eax, 03Dh
db 0Fh,087h,0E0h,01h,00h,00h ; ja 0x77290a
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x772ab9]
dd offset loc_772ab9
loc_772731:
push ebp
push ebp
jmp near ptr loc_7728ff
loc_772738:
push 1
push 1
jmp near ptr loc_7728ff
loc_772741:
push 1
push 2
jmp near ptr loc_7728ff
loc_77274a:
push 2
push 3
jmp near ptr loc_7728ff
loc_772753:
push 1
push 4
jmp near ptr loc_7728ff
loc_77275c:
push 1
push 5
jmp near ptr loc_7728ff
loc_772765:
push ebp
push 6
jmp near ptr loc_7728ff
loc_77276d:
push 1
push 7
jmp near ptr loc_7728ff
loc_772776:
push 1
push 8
jmp near ptr loc_7728ff
loc_77277f:
push 1
push 9
jmp near ptr loc_7728ff
loc_772788:
push 1
push 0Ah
jmp near ptr loc_7728ff
loc_772791:
push 2
push 0Bh
jmp near ptr loc_7728ff
loc_77279a:
push 1
push 0Ch
jmp near ptr loc_7728ff
loc_7727a3:
push 2
push 0Dh
jmp near ptr loc_7728ff
loc_7727ac:
push 3
push 0Eh
jmp near ptr loc_7728ff
loc_7727b5:
push 4
push 0Fh
jmp near ptr loc_7728ff
loc_7727be:
push 5
push 010h
jmp near ptr loc_7728ff
loc_7727c7:
push 6
push 011h
jmp near ptr loc_7728ff
loc_7727d0:
push 6
push 012h
jmp near ptr loc_7728ff
loc_7727d9:
push 6
push 013h
jmp near ptr loc_7728ff
loc_7727e2:
push 3
push 014h
jmp near ptr loc_7728ff
loc_7727eb:
push 2
push 015h
jmp near ptr loc_7728ff
loc_7727f4:
push 3
push 016h
jmp near ptr loc_7728ff
loc_7727fd:
push 1
push 017h
jmp near ptr loc_7728ff
loc_772806:
push 2
push 018h
jmp near ptr loc_7728ff
loc_77280f:
push 1
push 019h
jmp near ptr loc_7728ff
loc_772818:
push 1
push 01Ah
jmp near ptr loc_7728ff
loc_772821:
push 1
push 01Bh
jmp near ptr loc_7728ff
loc_77282a:
push 2
push 01Ch
jmp near ptr loc_7728ff
loc_772833:
push 1
push 01Dh
jmp near ptr loc_7728ff
loc_77283c:
push 2
push 01Eh
jmp near ptr loc_7728ff
loc_772845:
push 1
push 021h
jmp near ptr loc_7728ff
loc_77284e:
push 2
push 022h
jmp near ptr loc_7728ff
loc_772857:
push 1
push 023h
jmp near ptr loc_7728ff
loc_772860:
push 2
push 024h
jmp near ptr loc_7728ff
loc_772869:
push 1
push 025h
jmp near ptr loc_7728ff
loc_772872:
push 1
push 026h
jmp near ptr loc_7728ff
loc_77287b:
push ebp
push 027h
jmp short loc_7728ff
loc_772880:
push ebp
push 028h
jmp short loc_7728ff
loc_772885:
push 1
push 029h
jmp short loc_7728ff
loc_77288b:
push 1
push 02Ah
jmp short loc_7728ff
loc_772891:
push 1
push 02Bh
jmp short loc_7728ff
loc_772897:
push 1
push 02Ch
jmp short loc_7728ff
loc_77289d:
push 1
push 02Dh
jmp short loc_7728ff
loc_7728a3:
push 1
push 02Eh
jmp short loc_7728ff
loc_7728a9:
push 1
push 02Fh
jmp short loc_7728ff
loc_7728af:
push 1
push 030h
jmp short loc_7728ff
loc_7728b5:
push 1
push 031h
jmp short loc_7728ff
loc_7728bb:
push ebp
push 032h
jmp short loc_7728ff
loc_7728c0:
push ebp
push 033h
jmp short loc_7728ff
loc_7728c5:
push ebp
push 034h
jmp short loc_7728ff
loc_7728ca:
push ebp
push 035h
jmp short loc_7728ff
loc_7728cf:
push ebp
push 036h
jmp short loc_7728ff
loc_7728d4:
push ebp
push 037h
jmp short loc_7728ff
loc_7728d9:
push ebp
push 038h
jmp short loc_7728ff
loc_7728de:
push ebp
push 039h
jmp short loc_7728ff
loc_7728e3:
push ebp
push 03Ah
jmp short loc_7728ff
loc_7728e8:
push ebp
push 03Bh
jmp short loc_7728ff
loc_7728ed:
push ebp
push 03Ch
jmp short loc_7728ff
loc_7728f2:
push ebp
push 03Dh
jmp short loc_7728ff
loc_7728f7:
push ebp
push 03Eh
jmp short loc_7728ff
loc_7728fc:
push ebp
push 03Fh
loc_7728ff:
mov ecx, dword ptr ds:[unk_c96438]
call near ptr ?Production@CAssembler@D3DXShader@@IAEXII@Z
loc_77290a:
mov eax, dword ptr ds:[unk_c96424]
movsx edx, word ptr [edi + ?d3dxasm_lhs@D3DXShader@@3PAFA]
neg esi
lea eax, [eax + esi*2]
mov dword ptr ds:[unk_c96424], eax
movsx ecx, word ptr [eax]
sub dword ptr ds:[unk_c96420], ebx
cmp ecx, ebp
jne short loc_772985
cmp edx, ebp
jne short loc_772985
inc eax
inc eax
push 010h
mov dword ptr ds:[unk_c96424], eax
pop esi
mov word ptr [eax], si
add dword ptr ds:[unk_c96420], 4
mov eax, dword ptr ds:[unk_c9641c]
mov ecx, dword ptr ds:[unk_c96420]
mov dword ptr [ecx], eax
mov eax, dword ptr ds:[unk_c96428]
cmp eax, ebp
jge short loc_772978
mov ecx, dword ptr ds:[unk_c96438]
call near ptr ?Token@CAssembler@D3DXShader@@IAEHXZ
cmp eax, ebp
mov dword ptr ds:[unk_c96428], eax
jge short loc_772978
xor eax, eax
mov dword ptr ds:[unk_c96428], eax
cmp eax, ebp
loc_772978:
db 0Fh,085h,09Ch,0FCh,0FFh,0FFh ; jne 0x77261a
xor eax, eax
jmp near ptr loc_772ab4
loc_772985:
lea esi, [edx + edx*1]
movsx edx, word ptr [esi + ?d3dxasm_gindex@D3DXShader@@3PAFA]
cmp edx, ebp
je short loc_7729b5
add edx, ecx
js short loc_7729b5
cmp edx, 0127h
jg short loc_7729b5
add edx, edx
movsx edi, word ptr [edx + ?d3dxasm_check@D3DXShader@@3PAFA]
cmp edi, ecx
jne short loc_7729b5
movsx esi, word ptr [edx + ?d3dxasm_table@D3DXShader@@3PAFA]
jmp short loc_7729bc
loc_7729b5:
movsx esi, word ptr [esi + unk_8d8188]
loc_7729bc:
cmp eax, offset unk_c96416
jae near ptr loc_772a9f
inc eax
inc eax
mov dword ptr ds:[unk_c96424], eax
mov word ptr [eax], si
mov eax, dword ptr ds:[unk_c9641c]
jmp near ptr loc_772a7a
loc_7729db:
cmp dword ptr ds:[unk_c9642c], ebp
jne short loc_772a00
push offset aSyntaxError
push dword ptr ds:[unk_c96438]
call near ptr ?Error@CAssembler@D3DXShader@@IAAXPBDZZ
inc dword ptr ds:[unk_c96430]
mov eax, dword ptr ds:[unk_c96428]
pop ecx
pop ecx
loc_772a00:
push 3
pop ecx
cmp dword ptr ds:[unk_c9642c], ecx
jge near ptr loc_772a93
mov dword ptr ds:[unk_c9642c], ecx
mov ecx, dword ptr ds:[unk_c96424]
mov edx, 0100h
loc_772a20:
movsx eax, word ptr [ecx]
movsx eax, word ptr [eax*2 + ?d3dxasm_sindex@D3DXShader@@3PAFA]
cmp eax, ebp
je short loc_772a41
add eax, edx
js short loc_772a41
cmp eax, edi
jg short loc_772a41
cmp word ptr [eax*2 + ?d3dxasm_check@D3DXShader@@3PAFA], dx
je short loc_772a5a
loc_772a41:
cmp ecx, offset unk_c96030
jbe short loc_772ab1
dec ecx
dec ecx
sub dword ptr ds:[unk_c96420], 4
mov dword ptr ds:[unk_c96424], ecx
jmp short loc_772a20
loc_772a5a:
cmp ecx, offset unk_c96416
jae short loc_772a9f
movsx esi, word ptr [eax*2 + ?d3dxasm_table@D3DXShader@@3PAFA]
inc ecx
inc ecx
mov dword ptr ds:[unk_c96424], ecx
mov word ptr [ecx], si
mov eax, dword ptr ds:[unk_c96418]
loc_772a7a:
add dword ptr ds:[unk_c96420], 4
mov ecx, dword ptr ds:[unk_c96420]
mov dword ptr [ecx], eax
mov eax, dword ptr ds:[unk_c96428]
db 0E9h,087h,0FBh,0FFh,0FFh ; jmp 0x77261a
loc_772a93:
cmp eax, ebp
je short loc_772ab1
or eax, 0FFFFFFFFh
db 0E9h,076h,0FBh,0FFh,0FFh ; jmp 0x772615
loc_772a9f:
push offset aYaccStackOverf
push dword ptr ds:[unk_c96438]
call near ptr ?Error@CAssembler@D3DXShader@@IAAXPBDZZ
pop ecx
pop ecx
loc_772ab1:
xor eax, eax
inc eax
loc_772ab4:
pop edi
pop esi
pop ebp
pop ebx
ret
loc_772ab9:
dd offset loc_772731
dd offset loc_772738
dd offset loc_772741
dd offset loc_77274a
dd offset loc_772753
dd offset loc_77275c
dd offset loc_772765
dd offset loc_77276d
dd offset loc_772776
dd offset loc_77277f
dd offset loc_772788
dd offset loc_772791
dd offset loc_77279a
dd offset loc_7727a3
dd offset loc_7727ac
dd offset loc_7727b5
dd offset loc_7727be
dd offset loc_7727c7
dd offset loc_7727d0
dd offset loc_7727d9
dd offset loc_7727e2
dd offset loc_7727eb
dd offset loc_7727f4
dd offset loc_7727fd
dd offset loc_772806
dd offset loc_77280f
dd offset loc_772818
dd offset loc_772821
dd offset loc_77282a
dd offset loc_772833
dd offset loc_77283c
dd offset loc_772845
dd offset loc_77284e
dd offset loc_772857
dd offset loc_772860
dd offset loc_772869
dd offset loc_772872
dd offset loc_77287b
dd offset loc_772880
dd offset loc_772885
dd offset loc_77288b
dd offset loc_772891
dd offset loc_772897
dd offset loc_77289d
dd offset loc_7728a3
dd offset loc_7728a9
dd offset loc_7728af
dd offset loc_7728b5
dd offset loc_7728bb
dd offset loc_7728c0
dd offset loc_7728c5
dd offset loc_7728ca
dd offset loc_7728cf
dd offset loc_7728d4
dd offset loc_7728d9
dd offset loc_7728de
dd offset loc_7728e3
dd offset loc_7728e8
dd offset loc_7728ed
dd offset loc_7728f2
dd offset loc_7728f7
dd offset loc_7728fc
.text ends
end
