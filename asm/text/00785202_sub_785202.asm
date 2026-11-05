.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
public sub_785202
public loc_78527f
public loc_7852b9
public loc_7852bf
public loc_7852c3
public loc_7852cd
public loc_7852e5
public loc_7852e9
public loc_785321
public loc_785323
public loc_785329
public loc_78535f
public loc_78536c
public loc_78536e
public loc_785373
public loc_785377
public loc_78537b
public loc_785385
public loc_78538a
public loc_78538c
public loc_785390
public loc_785392
public loc_785394
public loc_78539f
public loc_7853a7
public loc_7853bd
public loc_7853c4
public loc_7853c6
public loc_785432
public loc_785437
.text segment byte public use32 'CODE'
sub_785202:
mov edx, dword ptr [esp + 8]
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 0Ch]
mov eax, ecx
push edi
mov edi, dword ptr [esp + 018h]
xor ebx, ebx
and eax, 0FFFFFFh
cmp dword ptr [esp + 01Ch], ebx
mov dword ptr [esi], ecx
mov dword ptr [esi + 4], edx
mov dword ptr [esi + 0Ch], edi
jne near ptr loc_7853c6
mov ebx, ecx
and ebx, 0F0000000h
je near ptr loc_785390
cmp ebx, 010000000h
je near ptr loc_78538a
cmp ebx, 020000000h
je near ptr loc_785385
cmp ebx, 030000000h
je near ptr loc_785329
cmp ebx, 040000000h
je short loc_78527f
cmp ebx, 050000000h
jne near ptr loc_785394
and ecx, 0FF000000h
jmp near ptr loc_78535f
loc_78527f:
and ecx, 0FF000000h
mov eax, 048000000h
cmp ecx, eax
ja short loc_7852e9
je short loc_7852e5
mov eax, 044000000h
cmp ecx, eax
ja short loc_7852cd
je short loc_7852c3
cmp ecx, 040000000h
je short loc_7852c3
cmp ecx, 041000000h
je short loc_7852bf
cmp ecx, 042000000h
je short loc_7852bf
cmp ecx, 043000000h
loc_7852b9:
jne near ptr loc_785394
loc_7852bf:
push 8
jmp short loc_785323
loc_7852c3:
push 4
pop edi
mov edx, edi
jmp near ptr loc_785394
loc_7852cd:
cmp ecx, 045000000h
je short loc_7852bf
cmp ecx, 046000000h
je short loc_7852bf
cmp ecx, 047000000h
jmp short loc_7852b9
loc_7852e5:
push 6
jmp short loc_785323
loc_7852e9:
cmp ecx, 049000000h
je short loc_785321
cmp ecx, 04A000000h
je short loc_7852bf
cmp ecx, 04B000000h
je short loc_7852bf
cmp ecx, 04C000000h
je short loc_7852e5
cmp ecx, 04D000000h
je short loc_785321
cmp ecx, 04E000000h
je short loc_7852bf
cmp ecx, 04F000000h
jmp short loc_7852b9
loc_785321:
push 0Ch
loc_785323:
pop edx
push 4
pop edi
jmp short loc_785394
loc_785329:
and ecx, 0FF000000h
cmp ecx, 030000000h
je short loc_78537b
cmp ecx, 031000000h
je short loc_785377
cmp ecx, 032000000h
je short loc_785373
cmp ecx, 033000000h
je short loc_78538a
cmp ecx, 034000000h
je short loc_785373
cmp ecx, 035000000h
je short loc_78536c
loc_78535f:
cmp ecx, 050000000h
jne short loc_785394
lea edx, [eax + eax*2]
jmp short loc_78538c
loc_78536c:
mov edx, eax
loc_78536e:
xor edi, edi
inc edi
jmp short loc_785394
loc_785373:
mov edx, eax
jmp short loc_785392
loc_785377:
xor edx, edx
jmp short loc_78538c
loc_78537b:
cmp edi, -1
lea edx, [eax + eax*1]
jne short loc_785394
jmp short loc_78536e
loc_785385:
lea edx, [eax + eax*1]
jmp short loc_78538c
loc_78538a:
mov edx, eax
loc_78538c:
mov edi, eax
jmp short loc_785394
loc_785390:
xor edx, edx
loc_785392:
xor edi, edi
loc_785394:
or ebx, 0FFFFFFFFh
cmp dword ptr [esi + 4], ebx
jne short loc_78539f
mov dword ptr [esi + 4], edx
loc_78539f:
cmp dword ptr [esi + 0Ch], ebx
jne short loc_7853a7
mov dword ptr [esi + 0Ch], edi
loc_7853a7:
mov ecx, dword ptr [esi + 4]
cmp ecx, edx
jne short loc_7853bd
mov eax, dword ptr [esi + 0Ch]
cmp eax, edi
jne short loc_7853bd
cmp ecx, ebx
je short loc_7853bd
cmp eax, ebx
jne short loc_7853c4
loc_7853bd:
mov eax, 080004005h
jmp short loc_785437
loc_7853c4:
xor ebx, ebx
loc_7853c6:
mov eax, dword ptr [esi + 4]
shl eax, 2
push eax
call near ptr _Znwj
cmp eax, ebx
pop ecx
mov dword ptr [esi + 8], eax
je short loc_785432
mov eax, dword ptr [esi + 0Ch]
shl eax, 2
push eax
call near ptr _Znwj
cmp eax, ebx
pop ecx
mov dword ptr [esi + 010h], eax
je short loc_785432
mov ecx, dword ptr [esi + 4]
mov edi, dword ptr [esi + 8]
shl ecx, 2
mov edx, ecx
shr ecx, 2
or eax, 0FFFFFFFFh
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov ecx, dword ptr [esi + 0Ch]
mov edi, dword ptr [esi + 010h]
shl ecx, 2
mov edx, ecx
shr ecx, 2
or eax, 0FFFFFFFFh
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov dword ptr [esi + 024h], ebx
mov dword ptr [esi + 028h], ebx
mov dword ptr [esi + 030h], ebx
mov dword ptr [esi + 034h], ebx
xor eax, eax
jmp short loc_785437
loc_785432:
mov eax, 08007000Eh
loc_785437:
pop edi
pop esi
pop ebx
ret 010h
.text ends
end
