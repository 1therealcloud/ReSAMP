.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z:near
extern ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z:near
extern ?Vectorize@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH00@Z:near
public ?Unalias@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAII@Z
public loc_776545
public loc_776549
public loc_776552
public loc_776564
public loc_77657a
public loc_77657e
public loc_776586
public loc_776597
public loc_7765cb
public loc_7765ea
public loc_7765ec
public loc_7765f3
.text segment byte public use32 'CODE'
?Unalias@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAII@Z:
push ebp
mov ebp, esp
push ecx
push ecx
mov eax, dword ptr [ebp + 010h]
test eax, eax
push ebx
push esi
push edi
mov esi, ecx
mov dword ptr [ebp - 8], 1
jbe short loc_776586
mov ebx, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 4], eax
loc_776545:
push dword ptr [ebx]
jmp short loc_776552
loc_776549:
cmp dword ptr [edi + 4], -1
jne short loc_776564
mov dword ptr [ebx], eax
push eax
loc_776552:
mov ecx, dword ptr [esi + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov edi, eax
mov eax, dword ptr [edi + 020h]
cmp eax, -1
jne short loc_776549
loc_776564:
push dword ptr [edi]
mov ecx, dword ptr [esi + 8]
call near ptr ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z
test byte ptr [eax + 4], 080h
je short loc_77657a
cmp dword ptr [edi + 4], -1
je short loc_77657e
loc_77657a:
and dword ptr [ebp - 8], 0
loc_77657e:
add ebx, 4
dec dword ptr [ebp - 4]
jne short loc_776545
loc_776586:
xor edi, edi
cmp dword ptr [ebp + 8], edi
je short loc_7765ea
cmp dword ptr [ebp - 8], edi
je short loc_7765ea
cmp dword ptr [ebp + 010h], edi
jbe short loc_7765cb
loc_776597:
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [esi + 8]
lea ebx, [eax + edi*4]
push dword ptr [ebx]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
fld qword ptr [eax + 010h]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push 0
push 0
push dword ptr [ecx + 050h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov dword ptr [ebx], eax
je short loc_7765f3
inc edi
cmp edi, dword ptr [ebp + 010h]
jb short loc_776597
loc_7765cb:
mov eax, dword ptr [esi + 8]
push 0
push 0
push 1
push 1
push dword ptr [eax + 050h]
mov ecx, esi
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr ?Vectorize@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH00@Z
test eax, eax
jl short loc_7765ec
loc_7765ea:
xor eax, eax
loc_7765ec:
pop edi
pop esi
pop ebx
leave
ret 0Ch
loc_7765f3:
mov eax, 08007000Eh
jmp short loc_7765ec
.text ends
end
