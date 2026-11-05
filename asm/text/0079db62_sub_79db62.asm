.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern _Znwj:near
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
public sub_79db62
public loc_79db7e
public loc_79dbfe
public loc_79dc00
public loc_79dc55
public loc_79dcb9
public loc_79dcd4
public loc_79dce6
public loc_79dce8
public loc_79dced
public loc_79dcf4
public loc_79dcf8
public loc_79dcfd
.text segment byte public use32 'CODE'
sub_79db62:
push ebp
mov ebp, esp
sub esp, 010h
and dword ptr [ebp - 4], 0
push ebx
push esi
mov esi, ecx
cmp dword ptr [esi + 088h], 0
push edi
jbe near ptr loc_79dce6
loc_79db7e:
mov eax, dword ptr [esi + 0144h]
mov ecx, dword ptr [ebp - 4]
mov edx, dword ptr [eax + ecx*4]
test edx, edx
je near ptr loc_79dcd4
mov ecx, dword ptr [edx]
mov eax, ecx
and eax, 0FF000000h
cmp eax, 0E1000000h
je near ptr loc_79dcd4
test eax, eax
je near ptr loc_79dcd4
sub eax, 034000000h
mov ebx, 0FFFFFFh
and ecx, ebx
neg eax
sbb eax, eax
and eax, ecx
shl eax, 2
mov dword ptr [ebp - 8], ecx
mov ecx, dword ptr [edx + 8]
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [eax + ecx*1]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + eax*4]
test byte ptr [eax + 5], 1
je near ptr loc_79dcd4
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_79dbfe
mov ecx, eax
call near ptr sub_7851ab
mov edi, eax
jmp short loc_79dc00
loc_79dbfe:
xor edi, edi
loc_79dc00:
test edi, edi
je near ptr loc_79dced
mov eax, dword ptr [ebp - 8]
push 0
push dword ptr [ebp - 8]
and eax, ebx
push dword ptr [ebp - 8]
or eax, 010000000h
push eax
mov ecx, edi
call near ptr sub_785202
test eax, eax
jl near ptr loc_79dcf4
mov eax, dword ptr [esi + 0144h]
mov ecx, dword ptr [ebp - 4]
push dword ptr [eax + ecx*4]
mov ecx, edi
call near ptr sub_7854e4
test eax, eax
jl near ptr loc_79dcf4
xor ebx, ebx
cmp dword ptr [ebp - 8], ebx
mov dword ptr [ebp - 010h], ebx
jbe short loc_79dcb9
mov eax, dword ptr [ebp - 0Ch]
mov dword ptr [ebp - 0Ch], eax
loc_79dc55:
push ecx
fldz
push ecx
fstp qword ptr [esp]
push ebx
push 0
push dword ptr [esi + 060h]
mov ecx, esi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + eax*4]
and dword ptr [ecx + 020h], 0
mov ecx, dword ptr [edi + 010h]
mov edx, dword ptr [ebp - 4]
mov dword ptr [ecx + ebx*4], eax
mov ecx, dword ptr [esi + 0144h]
mov ecx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [ecx + 8]
mov ebx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebx + ecx*1]
mov edx, dword ptr [edi + 8]
mov ebx, dword ptr [ebp - 010h]
mov dword ptr [edx + ebx*4], ecx
mov ecx, dword ptr [esi + 0144h]
mov edx, dword ptr [ebp - 4]
mov ecx, dword ptr [ecx + edx*4]
mov edx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ecx + 8]
add dword ptr [ebp - 0Ch], 4
inc ebx
cmp ebx, dword ptr [ebp - 8]
mov dword ptr [edx + ecx*1], eax
mov dword ptr [ebp - 010h], ebx
jb short loc_79dc55
loc_79dcb9:
lea eax, [esi + 0134h]
mov ecx, dword ptr [eax]
cmp ecx, 0200h
jae short loc_79dcf8
mov edx, dword ptr [esi + 0140h]
mov dword ptr [edx + ecx*4], edi
inc dword ptr [eax]
loc_79dcd4:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [esi + 088h]
jb near ptr loc_79db7e
loc_79dce6:
xor eax, eax
loc_79dce8:
pop edi
pop esi
pop ebx
leave
ret
loc_79dced:
mov eax, 08007000Eh
jmp short loc_79dce8
loc_79dcf4:
mov esi, eax
jmp short loc_79dcfd
loc_79dcf8:
mov esi, 08007000Eh
loc_79dcfd:
push 1
mov ecx, edi
call near ptr sub_784bd1
mov eax, esi
jmp short loc_79dce8
.text ends
end
