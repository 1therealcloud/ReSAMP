.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z:near
extern sub_784bd1:near
extern sub_78506d:near
extern sub_7854e4:near
extern sub_785538:near
extern sub_7b00be:near
public sub_7b00fc
public loc_7b0126
public loc_7b0178
public loc_7b017b
public loc_7b019d
public loc_7b0284
public loc_7b02bb
public loc_7b02de
public loc_7b02ea
public loc_7b02f3
public loc_7b0305
public loc_7b030a
public loc_7b030c
public loc_7b030f
.text segment byte public use32 'CODE'
sub_7b00fc:
push ebp
mov ebp, esp
sub esp, 054h
push ebx
mov ebx, ecx
call near ptr sub_7b00be
test eax, eax
jl near ptr loc_7b030c
and dword ptr [ebp - 4], 0
push esi
mov esi, dword ptr [ebx + 0Ch]
test esi, esi
push edi
mov dword ptr [ebp - 024h], esi
jbe near ptr loc_7b02ea
loc_7b0126:
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp - 4]
mov edi, dword ptr [eax + ecx*4]
mov ecx, edi
mov dword ptr [ebp - 0Ch], edi
call near ptr sub_785538
test eax, eax
jne near ptr loc_7b02de
mov esi, dword ptr [edi]
and dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebx]
lea ecx, [ebp - 01Ch]
push ecx
and esi, 0FFFFFFh
push edi
mov ecx, ebx
mov dword ptr [ebp - 8], esi
call dword ptr [eax + 024h]
test eax, eax
je near ptr loc_7b02bb
mov eax, esi
dec eax
neg eax
sbb eax, eax
and eax, 0FFFFFFFDh
add eax, 3
shl eax, 2
mov dword ptr [ebp - 014h], eax
jmp short loc_7b017b
loc_7b0178:
mov esi, dword ptr [ebp - 8]
loc_7b017b:
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebx + 0E0h]
jb short loc_7b019d
or eax, 0FFFFFFFFh
lea edi, [ebp - 044h]
stosd
stosd
stosd
stosd
or eax, 0FFFFFFFFh
lea edi, [ebp - 034h]
stosd
stosd
stosd
stosd
mov edi, dword ptr [ebp - 0Ch]
loc_7b019d:
mov eax, dword ptr [ebp - 01Ch]
mov ecx, dword ptr [edi + 8]
imul eax, esi
mov edi, dword ptr [ebp - 014h]
lea eax, [ecx + eax*4]
mov ecx, esi
shl ecx, 2
mov esi, eax
mov dword ptr [ebp - 018h], eax
lea edi, [ebp + edi*1 - 034h]
xor eax, eax
repe cmpsb
je near ptr loc_7b0284
mov eax, dword ptr [ebp - 8]
push -1
and eax, 0FFFFFFh
push -1
or eax, 010000000h
push eax
mov ecx, ebx
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, -1
je near ptr loc_7b030f
mov ecx, dword ptr [ebx + 018h]
mov edi, dword ptr [ecx + eax*4]
push dword ptr [ebp - 0Ch]
mov ecx, edi
mov dword ptr [ebp - 020h], edi
call near ptr sub_7854e4
test eax, eax
jl near ptr loc_7b030a
push dword ptr [ebp - 010h]
mov esi, dword ptr [ebp - 014h]
mov eax, dword ptr [ebx]
lea ecx, [ebp - 054h]
push ecx
push dword ptr [ebp - 8]
lea esi, [ebp + esi*1 - 044h]
push esi
push dword ptr [ebp - 4]
mov ecx, ebx
call dword ptr [eax + 06Ch]
test eax, eax
jl near ptr loc_7b030a
mov eax, dword ptr [esi]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [ebp - 010h]
mov dword ptr [ebp + ecx*4 - 054h], eax
mov eax, dword ptr [ebp - 8]
mov edi, dword ptr [edi + 010h]
shl eax, 2
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp - 020h]
and ecx, 3
rep movsb
mov edi, dword ptr [edx + 8]
mov esi, dword ptr [ebp - 018h]
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
inc dword ptr [ebp - 010h]
mov ecx, edx
and ecx, 3
rep movsb
mov edi, dword ptr [ebp - 014h]
mov esi, dword ptr [ebp - 018h]
mov ecx, eax
shr ecx, 2
lea edi, [ebp + edi*1 - 034h]
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
loc_7b0284:
mov ecx, dword ptr [ebp - 8]
mov esi, dword ptr [ebp - 014h]
mov edi, dword ptr [ebp - 018h]
shl ecx, 2
mov eax, ecx
shr ecx, 2
lea esi, [ebp + esi*1 - 044h]
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebx]
lea ecx, [ebp - 01Ch]
push ecx
push dword ptr [ebp - 0Ch]
mov ecx, ebx
call dword ptr [eax + 024h]
test eax, eax
mov edi, dword ptr [ebp - 0Ch]
jne near ptr loc_7b0178
loc_7b02bb:
push edi
mov ecx, ebx
call near ptr sub_78506d
cmp eax, -1
je short loc_7b030f
push 1
mov ecx, edi
call near ptr sub_784bd1
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp - 4]
and dword ptr [eax + ecx*4], 0
mov esi, dword ptr [ebp - 024h]
loc_7b02de:
inc dword ptr [ebp - 4]
cmp dword ptr [ebp - 4], esi
jb near ptr loc_7b0126
loc_7b02ea:
cmp esi, dword ptr [ebx + 0Ch]
mov ecx, esi
jae short loc_7b0305
xor edx, edx
loc_7b02f3:
mov eax, dword ptr [ebx + 018h]
mov edi, dword ptr [eax + ecx*4]
mov dword ptr [edx + eax*1], edi
inc ecx
add edx, 4
cmp ecx, dword ptr [ebx + 0Ch]
jb short loc_7b02f3
loc_7b0305:
sub dword ptr [ebx + 0Ch], esi
xor eax, eax
loc_7b030a:
pop edi
pop esi
loc_7b030c:
pop ebx
leave
ret
loc_7b030f:
mov eax, 08007000Eh
jmp short loc_7b030a
.text ends
end
