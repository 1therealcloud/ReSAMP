.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern sub_785538:near
extern sub_78589b:near
extern sub_7858e9:near
extern sub_78937f:near
public sub_7896c6
public loc_7896e3
public loc_7896e5
public loc_7896ea
public loc_7896ec
public loc_789736
public loc_78974f
public loc_789757
public loc_789788
public loc_789798
public loc_7897c2
public loc_7897cd
public loc_7897d6
public loc_7897eb
public loc_7897f8
public loc_7897fe
public loc_78981c
public loc_789830
public loc_789859
public loc_789871
public loc_78987a
public loc_789896
public loc_7898ca
public loc_7898de
.text segment byte public use32 'CODE'
sub_7896c6:
push ebp
mov ebp, esp
sub esp, 0410h
push ebx
push esi
push edi
mov edi, ecx
call near ptr sub_78937f
xor ebx, ebx
cmp dword ptr [edi + 0Ch], ebx
mov dword ptr [ebp - 010h], ebx
ja short loc_7896ec
loc_7896e3:
xor eax, eax
loc_7896e5:
pop edi
pop esi
pop ebx
leave
ret
loc_7896ea:
xor ebx, ebx
loc_7896ec:
mov eax, dword ptr [edi + 018h]
mov ecx, dword ptr [ebp - 010h]
mov esi, dword ptr [eax + ecx*4]
push dword ptr [esi + 018h]
call near ptr _ZdlPv
push dword ptr [esi + 020h]
call near ptr _ZdlPv
pop ecx
pop ecx
mov ecx, esi
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi + 01Ch], ebx
mov dword ptr [esi + 020h], ebx
call near ptr sub_785538
test eax, eax
jne near ptr loc_7898ca
cmp dword ptr [esi + 0Ch], ebx
mov dword ptr [ebp - 8], ebx
jbe short loc_789757
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [edi + 010h]
mov eax, dword ptr [esi + 010h]
mov dword ptr [ebp - 4], ecx
loc_789736:
mov ebx, dword ptr [eax]
mov ecx, dword ptr [edi + 014h]
mov ecx, dword ptr [ecx + ebx*4]
mov ebx, dword ptr [ecx]
mov ebx, dword ptr [edx + ebx*4]
test byte ptr [ebx + 4], 5
je short loc_78974f
mov ecx, dword ptr [ecx + 040h]
add dword ptr [ebp - 8], ecx
loc_78974f:
add eax, 4
dec dword ptr [ebp - 4]
jne short loc_789736
loc_789757:
mov eax, dword ptr [ebp - 8]
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [esi + 020h], eax
je near ptr loc_7898de
xor ebx, ebx
cmp dword ptr [esi + 0Ch], ebx
mov dword ptr [ebp - 8], ebx
jbe short loc_7897d6
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [edi + 014h]
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [esi + 0Ch]
mov dword ptr [ebp - 0Ch], eax
loc_789788:
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [eax]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 4]
cmp eax, -1
je short loc_7897cd
loc_789798:
mov eax, dword ptr [ecx + eax*4]
mov ebx, dword ptr [eax]
mov edx, dword ptr [edi + 010h]
mov edx, dword ptr [edx + ebx*4]
test byte ptr [edx + 4], 2
je short loc_7897c2
cmp dword ptr [ebp - 8], 0100h
jae short loc_7897c2
mov ebx, dword ptr [ebp - 8]
mov edx, dword ptr [eax + 02Ch]
inc dword ptr [ebp - 8]
mov dword ptr [ebp + ebx*4 - 0410h], edx
loc_7897c2:
mov eax, dword ptr [eax + 4]
cmp eax, -1
jne short loc_789798
mov ebx, dword ptr [ebp - 8]
loc_7897cd:
add dword ptr [ebp - 4], 4
dec dword ptr [ebp - 0Ch]
jne short loc_789788
loc_7897d6:
cmp dword ptr [esi + 4], 0
jbe short loc_789830
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [edi + 010h]
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [esi + 4]
mov dword ptr [ebp - 0Ch], eax
loc_7897eb:
mov eax, dword ptr [ebp - 4]
mov edx, dword ptr [eax]
mov eax, dword ptr [edi + 014h]
mov eax, dword ptr [eax + edx*4]
jmp short loc_7897fe
loc_7897f8:
mov edx, dword ptr [edi + 014h]
mov eax, dword ptr [edx + eax*4]
loc_7897fe:
mov edx, dword ptr [eax]
mov edx, dword ptr [ecx + edx*4]
test byte ptr [edx + 4], 2
je short loc_78981c
cmp ebx, 0100h
jae short loc_78981c
mov edx, dword ptr [eax + 02Ch]
mov dword ptr [ebp + ebx*4 - 0410h], edx
inc ebx
loc_78981c:
mov eax, dword ptr [eax + 4]
cmp eax, -1
jne short loc_7897f8
add dword ptr [ebp - 4], 4
dec dword ptr [ebp - 0Ch]
jne short loc_7897eb
mov dword ptr [ebp - 8], ebx
loc_789830:
test ebx, ebx
je near ptr loc_7898ca
push 0
push ebx
lea eax, [ebp - 0410h]
push eax
push offset sub_78589b
call near ptr sub_7858e9
xor ebx, ebx
inc ebx
cmp dword ptr [ebp - 8], ebx
mov dword ptr [ebp - 4], ebx
mov ecx, ebx
jbe short loc_78987a
loc_789859:
mov eax, dword ptr [ebp + ecx*4 - 0410h]
cmp eax, dword ptr [ebp + ecx*4 - 0414h]
je short loc_789871
mov dword ptr [ebp + ebx*4 - 0410h], eax
inc ebx
loc_789871:
inc ecx
cmp ecx, dword ptr [ebp - 8]
jb short loc_789859
mov dword ptr [ebp - 4], ebx
loc_78987a:
mov eax, ebx
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [esi + 018h], eax
je short loc_7898de
xor eax, eax
test ebx, ebx
mov dword ptr [ebp - 0Ch], eax
jbe short loc_7898ca
loc_789896:
mov ecx, dword ptr [ebp + eax*4 - 0410h]
mov eax, dword ptr [edi + 018h]
mov eax, dword ptr [eax + ecx*4]
mov edx, dword ptr [esi + 014h]
mov ebx, dword ptr [esi + 018h]
mov dword ptr [ebx + edx*4], ecx
inc dword ptr [esi + 014h]
mov ecx, dword ptr [eax + 01Ch]
mov edx, dword ptr [eax + 020h]
mov ebx, dword ptr [ebp - 010h]
mov dword ptr [edx + ecx*4], ebx
inc dword ptr [eax + 01Ch]
mov eax, dword ptr [ebp - 0Ch]
inc eax
cmp eax, dword ptr [ebp - 4]
mov dword ptr [ebp - 0Ch], eax
jb short loc_789896
loc_7898ca:
inc dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 010h]
cmp eax, dword ptr [edi + 0Ch]
jb near ptr loc_7896ea
jmp near ptr loc_7896e3
loc_7898de:
mov eax, 08007000Eh
jmp near ptr loc_7896e5
.text ends
end
