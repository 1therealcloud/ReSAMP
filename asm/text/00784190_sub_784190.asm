.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CCompiler@D3DXShader@@QAE@XZ:near
extern ??0CParse@D3DXShader@@QAE@XZ:near
extern ??1CCompiler@D3DXShader@@QAE@XZ:near
extern ??1CParse@D3DXShader@@QAE@XZ:near
extern ?CompileFunction@CCompiler@D3DXShader@@QAEJPAVCPreProcessor@2@PAVCNode@2@11HPBDKPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z:near
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?Parse@CParse@D3DXShader@@QAEJPAVCPreProcessor@2@KPAPAVCNode@2@@Z:near
extern _ZdlPv:near
extern _Znwj:near
extern aInternalErrorComp:byte
extern aThereWasAnErrorCo:byte
extern j_?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z:near
public sub_784190
public loc_7841f5
public loc_7841f8
public loc_784256
public loc_784268
public loc_78426f
public loc_784273
public loc_7842d1
public loc_7842e0
public loc_78431d
public loc_784329
public loc_784338
public loc_784368
public loc_7843c6
public loc_7843d2
public loc_7843f7
public loc_78441a
public loc_784426
public loc_784429
public loc_78448c
public loc_784491
public loc_7844a3
public loc_7844aa
public loc_7844ae
public loc_7844c4
public loc_7844d3
public loc_7844dc
public loc_7845a3
public loc_7845b1
public loc_7845b7
public loc_7845b8
public loc_7845bf
public loc_7845d4
public loc_7845da
public loc_7845e9
.text segment byte public use32 'CODE'
sub_784190:
push ebp
lea ebp, [esp - 068h]
sub esp, 0E0h
push esi
push edi
lea ecx, [ebp - 078h]
call near ptr ??0CParse@D3DXShader@@QAE@XZ
and dword ptr [ebp + 058h], 0
lea ecx, [ebp - 018h]
call near ptr ??0CCompiler@D3DXShader@@QAE@XZ
and dword ptr [ebp + 060h], 0
and dword ptr [ebp + 044h], 0
and dword ptr [ebp + 05Ch], 0
lea eax, [ebp + 058h]
push eax
push dword ptr [ebp + 074h]
lea ecx, [ebp - 078h]
push dword ptr [ebp + 070h]
call near ptr ?Parse@CParse@D3DXShader@@QAEJPAVCPreProcessor@2@KPAPAVCNode@2@@Z
test eax, eax
mov dword ptr [ebp + 064h], eax
jl near ptr loc_7845b8
mov eax, dword ptr [ebp + 058h]
mov edx, dword ptr [eax + 01Ch]
test edx, edx
push ebx
mov dword ptr [ebp + 050h], 2
mov dword ptr [ebp + 048h], edx
je near ptr loc_78441a
jmp short loc_7841f8
loc_7841f5:
mov edx, dword ptr [ebp + 048h]
loc_7841f8:
mov eax, dword ptr [edx + 8]
test eax, eax
je near ptr loc_784368
cmp dword ptr [eax + 4], 5
jne near ptr loc_784368
xor edi, edi
inc edi
cmp dword ptr [eax + 010h], edi
jne near ptr loc_784368
mov esi, dword ptr [eax + 014h]
mov eax, dword ptr [eax + 018h]
mov ecx, dword ptr [eax + 020h]
cmp dword ptr [ecx + 010h], 3
mov dword ptr [ebp + 040h], esi
jne near ptr loc_784368
cmp dword ptr [ecx + 014h], 01Ch
jne near ptr loc_784368
cmp dword ptr [ecx + 018h], edi
jne near ptr loc_784368
cmp dword ptr [ecx + 01Ch], edi
jne near ptr loc_784368
mov eax, dword ptr [eax + 028h]
test eax, eax
je near ptr loc_784368
loc_784256:
mov ecx, dword ptr [eax + 4]
cmp ecx, 0Dh
je short loc_784273
cmp ecx, 0Ch
jne short loc_784268
mov eax, dword ptr [eax + 020h]
jmp short loc_78426f
loc_784268:
cmp ecx, edi
jne short loc_784273
mov eax, dword ptr [eax + 8]
loc_78426f:
test eax, eax
jne short loc_784256
loc_784273:
mov ecx, dword ptr [eax + 010h]
cmp ecx, 4
jne near ptr loc_78431d
mov edi, dword ptr [eax + 018h]
mov eax, dword ptr [edi + 020h]
mov ebx, dword ptr [eax + 018h]
mov eax, dword ptr [edi + 024h]
mov ecx, dword ptr [eax + 020h]
mov eax, dword ptr [eax + 024h]
mov dword ptr [ebp + 03Ch], eax
mov eax, dword ptr [ebp + 044h]
cmp dword ptr [ebp + 060h], eax
mov dword ptr [ebp + 054h], edi
mov dword ptr [ebp + 04Ch], ecx
jne short loc_7842e0
lea eax, [eax + eax*1 + 2]
mov dword ptr [ebp + 044h], eax
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp + 064h], eax
je near ptr loc_7843c6
cmp dword ptr [ebp + 060h], 0
jbe short loc_7842d1
mov ecx, dword ptr [ebp + 060h]
mov esi, dword ptr [ebp + 05Ch]
mov edi, eax
rep movsd
mov edi, dword ptr [ebp + 054h]
loc_7842d1:
push dword ptr [ebp + 05Ch]
call near ptr _ZdlPv
mov eax, dword ptr [ebp + 064h]
pop ecx
mov dword ptr [ebp + 05Ch], eax
loc_7842e0:
mov eax, dword ptr [ebp + 05Ch]
mov ecx, dword ptr [ebp + 060h]
push 0
lea esi, [eax + ecx*4]
mov eax, dword ptr [ebp + 074h]
push esi
or eax, 4
push eax
push ebx
mov ebx, dword ptr [ebp + 070h]
push 1
push dword ptr [ebp + 03Ch]
lea ecx, [ebp - 018h]
push dword ptr [ebp + 04Ch]
push dword ptr [ebp + 058h]
push ebx
call near ptr ?CompileFunction@CCompiler@D3DXShader@@QAEJPAVCPreProcessor@2@PAVCNode@2@11HPBDKPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z
test eax, eax
mov dword ptr [ebp + 064h], eax
jl near ptr loc_7843d2
mov esi, dword ptr [esi]
inc dword ptr [ebp + 060h]
jmp short loc_784329
loc_78431d:
cmp ecx, 5
jne near ptr loc_7843f7
mov esi, dword ptr [eax + 018h]
loc_784329:
mov eax, dword ptr [esi]
push esi
call dword ptr [eax + 4]
mov eax, dword ptr [ebp + 040h]
mov eax, dword ptr [eax + 018h]
lea ecx, [eax + 1]
loc_784338:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_784338
sub eax, ecx
mov edi, eax
mov eax, dword ptr [esi]
push esi
call dword ptr [eax + 010h]
add edi, 4
add eax, 3
shr edi, 2
add edi, dword ptr [ebp + 050h]
shr eax, 2
lea eax, [edi + eax*1 + 4]
mov dword ptr [ebp + 050h], eax
mov eax, dword ptr [esi]
push esi
call dword ptr [eax + 8]
mov edx, dword ptr [ebp + 048h]
loc_784368:
mov edx, dword ptr [edx + 0Ch]
test edx, edx
mov dword ptr [ebp + 048h], edx
jne near ptr loc_7841f5
mov eax, dword ptr [ebp + 050h]
cmp eax, 2
je near ptr loc_78441a
mov esi, dword ptr [ebp + 078h]
push esi
shl eax, 2
push eax
call near ptr j_?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z
test eax, eax
mov dword ptr [ebp + 064h], eax
jl near ptr loc_7845b7
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 0Ch]
mov ebx, eax
mov dword ptr [ebx], 07FFE0000h
mov eax, dword ptr [ebp + 058h]
mov edx, dword ptr [eax + 01Ch]
add ebx, 4
test edx, edx
mov dword ptr [ebp + 074h], edx
je near ptr loc_7845b1
mov esi, dword ptr [ebp + 05Ch]
mov dword ptr [ebp + 054h], esi
jmp short loc_784429
loc_7843c6:
mov dword ptr [ebp + 064h], 08007000Eh
jmp near ptr loc_7845b7
loc_7843d2:
mov eax, dword ptr [ebp + 040h]
push dword ptr [eax + 018h]
add edi, 030h
push offset aThereWasAnErrorCo
push 0B57h
push edi
add ebx, 4
push ebx
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
jmp near ptr loc_7845b7
loc_7843f7:
push dword ptr [esi + 018h]
mov eax, dword ptr [ebp + 054h]
push offset aInternalErrorComp
add eax, 030h
push 0B58h
push eax
mov eax, dword ptr [ebp + 070h]
add eax, 4
push eax
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
loc_78441a:
mov dword ptr [ebp + 064h], 080004005h
jmp near ptr loc_7845b7
loc_784426:
mov edx, dword ptr [ebp + 074h]
loc_784429:
mov eax, dword ptr [edx + 8]
test eax, eax
je near ptr loc_7845a3
cmp dword ptr [eax + 4], 5
jne near ptr loc_7845a3
xor edi, edi
inc edi
cmp dword ptr [eax + 010h], edi
jne near ptr loc_7845a3
mov ecx, dword ptr [eax + 014h]
mov eax, dword ptr [eax + 018h]
mov dword ptr [ebp + 078h], ecx
mov ecx, dword ptr [eax + 020h]
cmp dword ptr [ecx + 010h], 3
jne near ptr loc_7845a3
cmp dword ptr [ecx + 014h], 01Ch
jne near ptr loc_7845a3
cmp dword ptr [ecx + 018h], edi
jne near ptr loc_7845a3
cmp dword ptr [ecx + 01Ch], edi
jne near ptr loc_7845a3
cmp dword ptr [eax + 024h], 0
jne short loc_78448c
cmp dword ptr [eax + 028h], 0
je near ptr loc_7845a3
loc_78448c:
mov eax, dword ptr [eax + 028h]
jmp short loc_7844aa
loc_784491:
mov ecx, dword ptr [eax + 4]
cmp ecx, 0Dh
je short loc_7844ae
cmp ecx, 0Ch
jne short loc_7844a3
mov eax, dword ptr [eax + 020h]
jmp short loc_7844aa
loc_7844a3:
cmp ecx, edi
jne short loc_7844ae
mov eax, dword ptr [eax + 8]
loc_7844aa:
test eax, eax
jne short loc_784491
loc_7844ae:
cmp dword ptr [eax + 010h], 4
jne short loc_7844c4
mov edi, dword ptr [esi]
and dword ptr [esi], 0
add esi, 4
mov dword ptr [ebp + 070h], edi
mov dword ptr [ebp + 054h], esi
jmp short loc_7844d3
loc_7844c4:
mov eax, dword ptr [eax + 018h]
mov ecx, dword ptr [eax]
push eax
mov dword ptr [ebp + 070h], eax
call dword ptr [ecx + 4]
mov edi, dword ptr [ebp + 070h]
loc_7844d3:
mov eax, dword ptr [ebp + 078h]
mov eax, dword ptr [eax + 018h]
lea esi, [eax + 1]
loc_7844dc:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_7844dc
sub eax, esi
lea esi, [eax + 1]
mov eax, dword ptr [edi]
push edi
call dword ptr [eax + 010h]
add eax, 3
shl eax, 0Eh
mov edx, eax
lea ecx, [esi + 3]
mov edi, ecx
shl edi, 0Eh
mov eax, 0FFFF0000h
and edi, eax
and edx, eax
lea eax, [edx + edi*1 + 030000h]
and eax, 07FFF0000h
or eax, 0FFFEh
mov dword ptr [ebx], eax
mov eax, ecx
push 4
pop edx
add ebx, edx
mov dword ptr [ebx], 047415246h
add ebx, edx
mov dword ptr [ebx], 8
add ebx, edx
shr eax, 2
lea ecx, [eax*4 + 8]
mov dword ptr [ebx], ecx
add ebx, edx
mov edx, dword ptr [ebp + 078h]
mov ecx, esi
mov esi, dword ptr [edx + 018h]
mov edx, ecx
shr ecx, 2
mov edi, ebx
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
lea edi, [ebx + eax*4]
mov ebx, dword ptr [ebp + 070h]
mov eax, dword ptr [ebx]
push ebx
mov dword ptr [ebp + 04Ch], edi
call dword ptr [eax + 010h]
mov ecx, dword ptr [ebx]
push ebx
mov dword ptr [ebp + 078h], eax
call dword ptr [ecx + 0Ch]
mov esi, eax
mov eax, dword ptr [ebp + 078h]
mov ecx, eax
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebx]
push ebx
call dword ptr [eax + 010h]
mov ecx, dword ptr [ebp + 04Ch]
add eax, 3
shr eax, 2
lea ebx, [ecx + eax*4]
mov eax, dword ptr [ebp + 070h]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov edx, dword ptr [ebp + 074h]
mov esi, dword ptr [ebp + 054h]
loc_7845a3:
mov edx, dword ptr [edx + 0Ch]
test edx, edx
mov dword ptr [ebp + 074h], edx
jne near ptr loc_784426
loc_7845b1:
mov dword ptr [ebx], 0FFFFh
loc_7845b7:
pop ebx
loc_7845b8:
xor edi, edi
cmp dword ptr [ebp + 060h], edi
jbe short loc_7845da
loc_7845bf:
mov eax, dword ptr [ebp + 05Ch]
lea esi, [eax + edi*4]
mov eax, dword ptr [esi]
test eax, eax
je short loc_7845d4
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
and dword ptr [esi], 0
loc_7845d4:
inc edi
cmp edi, dword ptr [ebp + 060h]
jb short loc_7845bf
loc_7845da:
mov ecx, dword ptr [ebp + 058h]
test ecx, ecx
pop edi
pop esi
je short loc_7845e9
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_7845e9:
push dword ptr [ebp + 05Ch]
call near ptr _ZdlPv
pop ecx
lea ecx, [ebp - 018h]
call near ptr ??1CCompiler@D3DXShader@@QAE@XZ
lea ecx, [ebp - 078h]
call near ptr ??1CParse@D3DXShader@@QAE@XZ
mov eax, dword ptr [ebp + 064h]
add ebp, 068h
leave
ret 010h
.text ends
end
