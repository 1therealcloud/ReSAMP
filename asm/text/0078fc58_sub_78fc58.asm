.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?IsBinary@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsUnary@CInstruction@D3DXShader@@QAEHXZ:near
extern sub_785538:near
extern sub_785569:near
extern sub_78557b:near
extern sub_78558d:near
extern sub_785609:near
extern sub_7892a0:near
public sub_78fc58
public loc_78fc71
public loc_78fcab
public loc_78fcba
public loc_78fce9
public loc_78fd07
public loc_78fd14
public loc_78fd53
public loc_78fda8
public loc_78fda9
public loc_78fdb0
public loc_78fe02
public loc_78fe15
public loc_78fe28
public loc_78fe3f
public loc_78fe74
public loc_78fe84
public loc_78feb1
public loc_78fec2
.text segment byte public use32 'CODE'
sub_78fc58:
push ebp
mov ebp, esp
sub esp, 030h
and dword ptr [ebp - 8], 0
push ebx
mov ebx, ecx
cmp dword ptr [ebx + 0Ch], 0
jbe near ptr loc_78fec2
push esi
push edi
loc_78fc71:
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp - 8]
mov esi, dword ptr [eax + ecx*4]
mov ecx, esi
call near ptr sub_785538
test eax, eax
jne near ptr loc_78feb1
mov edi, dword ptr [esi]
mov ecx, esi
and edi, 0FFFFFFh
call near ptr sub_78557b
test eax, eax
je short loc_78fcab
push 1
push edi
lea eax, [ebp - 030h]
push eax
push dword ptr [esi + 010h]
jmp near ptr loc_78fda9
loc_78fcab:
mov ecx, esi
call near ptr sub_78558d
test eax, eax
je short loc_78fcba
push 1
jmp short loc_78fd07
loc_78fcba:
mov ecx, esi
call near ptr sub_785569
test eax, eax
je short loc_78fce9
push 1
push edi
lea eax, [ebp - 030h]
push eax
mov eax, dword ptr [esi + 8]
lea eax, [eax + edi*4]
push eax
mov ecx, ebx
call near ptr sub_7892a0
push 0
push edi
lea eax, [ebp - 030h]
push eax
push dword ptr [esi + 8]
jmp near ptr loc_78fda9
loc_78fce9:
mov ecx, esi
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_78fd14
push 1
push edi
lea eax, [ebp - 030h]
push eax
push dword ptr [esi + 010h]
mov ecx, ebx
call near ptr sub_7892a0
push 0
loc_78fd07:
push edi
lea eax, [ebp - 030h]
push eax
push dword ptr [esi + 8]
jmp near ptr loc_78fda9
loc_78fd14:
mov ecx, esi
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_78fd53
push 1
push edi
lea eax, [ebp - 030h]
push eax
push dword ptr [esi + 010h]
mov ecx, ebx
call near ptr sub_7892a0
push 0
push edi
lea eax, [ebp - 030h]
push eax
push dword ptr [esi + 8]
mov ecx, ebx
call near ptr sub_7892a0
mov ecx, dword ptr [esi + 8]
push 0
lea eax, [ebp - 030h]
push edi
push eax
mov eax, dword ptr [esi + 0Ch]
lea eax, [ecx + eax*4]
jmp short loc_78fda8
loc_78fd53:
mov ecx, esi
call near ptr ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_78fdb0
push 1
push edi
lea eax, [ebp - 030h]
push eax
push dword ptr [esi + 010h]
mov ecx, ebx
call near ptr sub_7892a0
push 0
push edi
lea eax, [ebp - 030h]
push eax
push dword ptr [esi + 8]
mov ecx, ebx
call near ptr sub_7892a0
mov ecx, dword ptr [esi + 8]
push 0
push edi
lea eax, [ebp - 030h]
push eax
mov eax, dword ptr [esi + 0Ch]
lea eax, [ecx + eax*4]
push eax
mov ecx, ebx
call near ptr sub_7892a0
mov ecx, dword ptr [esi + 8]
push 0
lea eax, [ebp - 030h]
push edi
push eax
mov eax, dword ptr [esi + 0Ch]
lea eax, [ecx + eax*8]
loc_78fda8:
push eax
loc_78fda9:
mov ecx, ebx
call near ptr sub_7892a0
loc_78fdb0:
mov ecx, esi
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_78feb1
mov ecx, esi
call near ptr sub_785609
test eax, eax
je near ptr loc_78feb1
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [ecx]
mov edx, dword ptr [eax + edx*4]
or dword ptr [ebp - 014h], 0FFFFFFFFh
or dword ptr [ebp - 4], 0FFFFFFFFh
test edi, edi
mov dword ptr [ebp - 01Ch], edx
lea edx, [ecx + edi*4]
mov dword ptr [ebp - 018h], edx
mov edx, dword ptr [edx]
mov edx, dword ptr [eax + edx*4]
mov dword ptr [ebp - 020h], edx
jbe short loc_78fe3f
mov dword ptr [ebp - 0Ch], ecx
mov ecx, dword ptr [ebp - 018h]
mov dword ptr [ebp - 010h], ecx
mov dword ptr [ebp - 018h], edi
loc_78fe02:
mov ecx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ecx + 02Ch]
cmp ecx, dword ptr [ebp - 014h]
jae short loc_78fe15
mov dword ptr [ebp - 014h], ecx
loc_78fe15:
mov ecx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ecx + 02Ch]
cmp ecx, dword ptr [ebp - 4]
jae short loc_78fe28
mov dword ptr [ebp - 4], ecx
loc_78fe28:
add dword ptr [ebp - 0Ch], 4
add dword ptr [ebp - 010h], 4
dec dword ptr [ebp - 018h]
jne short loc_78fe02
mov eax, dword ptr [ebp - 014h]
cmp eax, dword ptr [ebp - 4]
jb short loc_78feb1
jne short loc_78fe74
loc_78fe3f:
mov eax, dword ptr [ebp - 020h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [ebp - 01Ch]
mov eax, dword ptr [ebx + 010h]
mov edx, dword ptr [edx]
mov edx, dword ptr [eax + edx*4]
mov eax, dword ptr [eax + ecx*4]
mov edx, dword ptr [edx + 4]
mov eax, dword ptr [eax + 4]
cmp edx, eax
jb short loc_78feb1
jne short loc_78fe74
mov edx, dword ptr [ebp - 01Ch]
mov eax, dword ptr [edx]
cmp eax, ecx
jb short loc_78feb1
jne short loc_78fe74
mov eax, dword ptr [edx + 8]
mov ecx, dword ptr [ebp - 020h]
cmp eax, dword ptr [ecx + 8]
jb short loc_78feb1
loc_78fe74:
and dword ptr [ebp - 4], 0
test edi, edi
jbe short loc_78feb1
mov eax, edi
shl eax, 2
mov dword ptr [ebp - 020h], eax
loc_78fe84:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [ebp - 4]
inc dword ptr [ebp - 4]
lea ecx, [eax + ecx*4]
mov edx, dword ptr [ecx]
mov dword ptr [ebp - 01Ch], edx
mov edx, dword ptr [ebp - 020h]
mov eax, dword ptr [edx + eax*1]
mov dword ptr [ecx], eax
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [ebp - 01Ch]
mov dword ptr [edx + eax*1], ecx
add edx, 4
cmp dword ptr [ebp - 4], edi
mov dword ptr [ebp - 020h], edx
jb short loc_78fe84
loc_78feb1:
inc dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 8]
cmp eax, dword ptr [ebx + 0Ch]
jb near ptr loc_78fc71
pop edi
pop esi
loc_78fec2:
xor eax, eax
pop ebx
leave
ret
.text ends
end
