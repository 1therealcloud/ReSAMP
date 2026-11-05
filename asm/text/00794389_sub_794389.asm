.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aValue:byte
extern sub_78283c:near
extern sub_783021:near
extern sub_783256:near
extern sub_78328e:near
extern sub_7931f4:near
public sub_794389
public loc_7943bd
public loc_7943c2
public loc_7943cb
public loc_7943ce
public loc_7943ee
public loc_7943f0
public loc_794418
public loc_79441a
public loc_794449
public loc_79445f
public loc_794461
public loc_794486
public loc_794488
public loc_79448c
public loc_794494
public loc_794498
public loc_7944a6
.text segment byte public use32 'CODE'
sub_794389:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
mov ebx, dword ptr [ebp + 8]
push esi
push edi
push 2
xor edi, edi
cmp ebx, edi
pop eax
mov dword ptr [ebp - 8], ecx
mov dword ptr [ebp - 4], eax
je short loc_7943cb
jle short loc_7943ce
cmp ebx, 4
jle short loc_7943c2
cmp ebx, 8
jle short loc_7943bd
cmp ebx, 0Ch
jg short loc_7943ce
mov dword ptr [ebp - 4], 3
jmp short loc_7943ce
loc_7943bd:
mov dword ptr [ebp - 4], eax
jmp short loc_7943ce
loc_7943c2:
mov dword ptr [ebp - 4], 1
jmp short loc_7943ce
loc_7943cb:
mov dword ptr [ebp - 4], edi
loc_7943ce:
push 050h
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_7943ee
push dword ptr [ebp + 018h]
mov ecx, eax
push 1
push edi
push edi
push edi
push edi
call near ptr sub_783021
mov esi, eax
jmp short loc_7943f0
loc_7943ee:
xor esi, esi
loc_7943f0:
cmp esi, edi
je near ptr loc_794494
push 024h
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_794418
push 0200h
push 1
push 1
push ebx
push edi
mov ecx, eax
call near ptr sub_78283c
jmp short loc_79441a
loc_794418:
xor eax, eax
loc_79441a:
cmp eax, edi
mov dword ptr [esi + 010h], eax
je short loc_79448c
push 040h
call near ptr _Znwj
cmp dword ptr [ebp - 4], 3
pop ecx
jne short loc_794449
cmp eax, edi
je short loc_79445f
push dword ptr [ebp + 018h]
fld qword ptr [ebp + 010h]
push ecx
push ecx
fstp qword ptr [esp]
push 3
mov ecx, eax
call near ptr sub_78328e
jmp short loc_794461
loc_794449:
cmp eax, edi
je short loc_79445f
push dword ptr [ebp + 018h]
mov ecx, eax
push dword ptr [ebp + 0Ch]
push dword ptr [ebp - 4]
call near ptr sub_783256
jmp short loc_794461
loc_79445f:
xor eax, eax
loc_794461:
cmp eax, edi
mov dword ptr [esi + 020h], eax
je short loc_79448c
push 014h
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_794486
push offset aValue
push edi
push dword ptr [esi + 020h]
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_794488
loc_794486:
xor eax, eax
loc_794488:
cmp eax, edi
jne short loc_794498
loc_79448c:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_794494:
xor eax, eax
jmp short loc_7944a6
loc_794498:
mov ecx, dword ptr [ebp - 8]
push esi
mov dword ptr [esi + 020h], eax
call near ptr sub_7931f4
mov eax, esi
loc_7944a6:
pop edi
pop esi
pop ebx
leave
ret 014h
.text ends
end
