.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aTypes:byte
extern sub_781f55:near
extern sub_783021:near
extern sub_7931f4:near
public sub_794678
public loc_79468d
public loc_794690
public loc_79469b
public loc_7946be
public loc_7946c0
public loc_7946df
public loc_7946ec
public loc_7946f7
public loc_7946fe
public loc_794701
public loc_794732
public loc_794734
public loc_794757
public loc_794763
public loc_79476b
.text segment byte public use32 'CODE'
sub_794678:
push ebp
mov ebp, esp
push ecx
push ebx
push esi
mov esi, dword ptr [ebp + 8]
cmp dword ptr [esi + 4], 1
push edi
mov dword ptr [ebp - 4], ecx
jne short loc_79469b
jmp short loc_794690
loc_79468d:
mov esi, dword ptr [esi + 0Ch]
loc_794690:
mov eax, dword ptr [esi + 8]
cmp dword ptr [eax + 4], 2
jne short loc_79468d
mov esi, eax
loc_79469b:
push 050h
call near ptr _Znwj
xor ebx, ebx
cmp eax, ebx
pop ecx
je short loc_7946be
add esi, 010h
push esi
push 1
push ebx
push ebx
push ebx
push ebx
mov ecx, eax
call near ptr sub_783021
mov edi, eax
jmp short loc_7946c0
loc_7946be:
xor edi, edi
loc_7946c0:
cmp edi, ebx
je near ptr loc_79476b
mov ecx, dword ptr [ebp + 0Ch]
cmp ecx, ebx
je short loc_7946df
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
cmp eax, ebx
mov dword ptr [edi + 020h], eax
je near ptr loc_794763
loc_7946df:
mov eax, dword ptr [edi + 020h]
cmp eax, ebx
lea esi, [edi + 010h]
mov dword ptr [ebp + 8], eax
jne short loc_794701
loc_7946ec:
mov ecx, dword ptr [ebp - 4]
push edi
call near ptr sub_7931f4
mov eax, edi
loc_7946f7:
pop edi
pop esi
pop ebx
leave
ret 8
loc_7946fe:
mov eax, dword ptr [ebp + 8]
loc_794701:
mov ecx, dword ptr [eax + 8]
cmp ecx, ebx
mov dword ptr [ebp + 0Ch], ecx
je short loc_794757
cmp dword ptr [ecx + 4], 0Ch
jne short loc_794757
cmp dword ptr [ecx + 010h], ebx
je short loc_794757
push 014h
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_794732
push offset aTypes
push ebx
push ebx
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_794734
loc_794732:
xor eax, eax
loc_794734:
cmp eax, ebx
mov dword ptr [esi], eax
je short loc_794763
mov eax, dword ptr [ebp + 0Ch]
push dword ptr [eax + 010h]
call near ptr sub_781f55
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 8], eax
mov esi, dword ptr [esi]
cmp dword ptr [esi + 8], ebx
je short loc_794763
mov eax, dword ptr [ebp + 8]
add esi, 0Ch
loc_794757:
mov eax, dword ptr [eax + 0Ch]
cmp eax, ebx
mov dword ptr [ebp + 8], eax
jne short loc_7946fe
jmp short loc_7946ec
loc_794763:
mov eax, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [eax]
loc_79476b:
xor eax, eax
jmp short loc_7946f7
.text ends
end
