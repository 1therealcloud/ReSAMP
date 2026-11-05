.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern aProgramTooComp:byte
extern sub_7899a1:near
public sub_7a126a
public loc_7a12a2
public loc_7a12c3
public loc_7a12c9
public loc_7a12db
public loc_7a12fc
public loc_7a1302
public loc_7a130a
public loc_7a1317
public loc_7a131b
public loc_7a1362
public loc_7a1382
public loc_7a1389
public loc_7a1390
.text segment byte public use32 'CODE'
sub_7a126a:
push ebp
mov ebp, esp
sub esp, 054h
push ebx
push esi
push edi
mov esi, ecx
push 012h
mov eax, 01010101h
pop ecx
lea edi, [ebp - 054h]
rep stosd
mov eax, dword ptr [esi + 088h]
test eax, eax
jbe near ptr loc_7a1317
lea ecx, [ebp - 054h]
mov dword ptr [ebp - 8], ecx
mov ecx, dword ptr [esi + 0144h]
mov dword ptr [ebp - 4], ecx
mov dword ptr [ebp - 0Ch], eax
loc_7a12a2:
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [eax]
test ecx, ecx
je short loc_7a130a
mov edx, dword ptr [ecx]
test edx, edx
je short loc_7a130a
mov eax, edx
and eax, 0FF000000h
cmp eax, 0E1000000h
jne short loc_7a12c3
xor edx, edx
jmp short loc_7a12c9
loc_7a12c3:
and edx, 0FFFFFFh
loc_7a12c9:
mov eax, dword ptr [ecx + 4]
cmp edx, eax
jae short loc_7a1302
mov ecx, dword ptr [ecx + 8]
mov ebx, dword ptr [esi + 014h]
lea edi, [ecx + edx*4]
sub eax, edx
loc_7a12db:
mov ecx, dword ptr [edi]
mov ecx, dword ptr [ebx + ecx*4]
mov edx, dword ptr [esi + 060h]
cmp dword ptr [ecx], edx
jne short loc_7a12fc
mov edx, dword ptr [ecx + 0Ch]
cmp edx, 3
jae short loc_7a12fc
mov ecx, dword ptr [ecx + 8]
lea edx, [edx + ecx*2]
add ecx, edx
and dword ptr [ebp + ecx*4 - 054h], 0
loc_7a12fc:
add edi, 4
dec eax
jne short loc_7a12db
loc_7a1302:
mov edi, dword ptr [ebp - 8]
xor eax, eax
stosd
stosd
stosd
loc_7a130a:
add dword ptr [ebp - 4], 4
add dword ptr [ebp - 8], 0Ch
dec dword ptr [ebp - 0Ch]
jne short loc_7a12a2
loc_7a1317:
xor edi, edi
xor ebx, ebx
loc_7a131b:
cmp dword ptr [ebp + ebx*4 - 054h], 0
je short loc_7a1362
push 3
xor edx, edx
pop ecx
mov eax, ebx
div ecx
mov ecx, dword ptr [ebp + 0Ch]
cmp dword ptr [ecx + eax*4], 0
jne short loc_7a1362
push ecx
fldz
push ecx
fstp qword ptr [esp]
push edx
push eax
push dword ptr [esi + 060h]
mov ecx, esi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ecx + edi*4], eax
je short loc_7a1389
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
and dword ptr [eax + 020h], 0
inc edi
cmp edi, dword ptr [ebp + 010h]
je short loc_7a1390
loc_7a1362:
inc ebx
cmp ebx, 012h
jb short loc_7a131b
push offset aProgramTooComp
push 011A9h
push 0
push esi
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
loc_7a1382:
pop edi
pop esi
pop ebx
leave
ret 0Ch
loc_7a1389:
mov eax, 08007000Eh
jmp short loc_7a1382
loc_7a1390:
xor eax, eax
jmp short loc_7a1382
.text ends
end
