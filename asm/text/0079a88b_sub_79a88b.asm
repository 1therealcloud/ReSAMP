.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _D3DXGetTargetDescByName@12:near
extern _Znwj:near
extern aUnsupportedCom:byte
extern aValue:byte
extern sub_781f55:near
extern sub_78283c:near
extern sub_783021:near
extern sub_7832c6:near
extern sub_7921dc:near
extern sub_7931f4:near
extern sub_79a3c0:near
public sub_79a88b
public loc_79a8d9
public loc_79a8db
public loc_79a8e2
public loc_79a905
public loc_79a911
public loc_79a914
public loc_79a933
public loc_79a935
public loc_79a95d
public loc_79a95f
public loc_79a9b9
public loc_79a9bc
public loc_79a9e0
public loc_79a9e2
public loc_79aa08
public loc_79aa0a
public loc_79aa2f
public loc_79aa31
public loc_79aa3e
public loc_79aa5c
.text segment byte public use32 'CODE'
sub_79a88b:
push ebp
mov ebp, esp
sub esp, 018h
mov eax, dword ptr [ebp + 8]
push ebx
push esi
xor esi, esi
cmp eax, esi
push edi
mov dword ptr [ebp - 8], ecx
mov dword ptr [ebp - 4], esi
je short loc_79a8d9
cmp dword ptr [ebp + 0Ch], esi
je short loc_79a8d9
lea edi, [eax + 010h]
lea eax, [ebp - 018h]
push eax
push 2
push dword ptr [edi + 8]
mov dword ptr [ebp - 0Ch], edi
call near ptr _D3DXGetTargetDescByName@12
test eax, eax
jge short loc_79a8e2
push dword ptr [edi + 8]
push offset aUnsupportedCom
push 0BE1h
push edi
push dword ptr [ebp - 8]
call near ptr sub_7921dc
add esp, 014h
loc_79a8d9:
xor eax, eax
loc_79a8db:
pop edi
pop esi
pop ebx
leave
ret 010h
loc_79a8e2:
mov eax, dword ptr [ebp - 014h]
mov ecx, 0FFFF0000h
and eax, ecx
cmp eax, 0FFFE0000h
je short loc_79a905
cmp eax, ecx
jne short loc_79a914
xor eax, eax
cmp dword ptr [ebp + 014h], esi
setne al
lea eax, [eax + eax*1 + 019h]
jmp short loc_79a911
loc_79a905:
xor eax, eax
cmp dword ptr [ebp + 014h], esi
setne al
lea eax, [eax + eax*1 + 01Ah]
loc_79a911:
mov dword ptr [ebp + 014h], eax
loc_79a914:
push 050h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_79a933
push edi
push 1
push esi
push esi
push 01Bh
push esi
mov ecx, eax
call near ptr sub_783021
mov ebx, eax
jmp short loc_79a935
loc_79a933:
xor ebx, ebx
loc_79a935:
cmp ebx, esi
je short loc_79a8d9
push 024h
call near ptr _Znwj
cmp eax, esi
pop ecx
mov edi, 0200h
je short loc_79a95d
push edi
push 1
push 1
push dword ptr [ebp + 014h]
mov ecx, eax
push 3
call near ptr sub_78283c
jmp short loc_79a95f
loc_79a95d:
xor eax, eax
loc_79a95f:
cmp eax, esi
mov dword ptr [ebx + 010h], eax
je near ptr loc_79aa3e
push dword ptr [ebp + 8]
call near ptr sub_781f55
cmp eax, esi
mov dword ptr [ebx + 020h], eax
je near ptr loc_79aa3e
mov ecx, dword ptr [ebp - 8]
push 1
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
call near ptr sub_79a3c0
cmp eax, esi
mov dword ptr [ebx + 024h], eax
je near ptr loc_79aa3e
push 050h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_79a9b9
push dword ptr [ebp - 0Ch]
mov ecx, eax
push 1
push esi
push esi
push esi
push esi
call near ptr sub_783021
mov dword ptr [ebp - 4], eax
jmp short loc_79a9bc
loc_79a9b9:
mov dword ptr [ebp - 4], esi
loc_79a9bc:
cmp dword ptr [ebp - 4], esi
je short loc_79aa3e
push 024h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_79a9e0
push edi
push 1
push 1
push dword ptr [ebp + 014h]
mov ecx, eax
push 3
call near ptr sub_78283c
jmp short loc_79a9e2
loc_79a9e0:
xor eax, eax
loc_79a9e2:
cmp eax, esi
mov ecx, dword ptr [ebp - 4]
mov dword ptr [ecx + 010h], eax
je short loc_79aa3e
push 014h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_79aa08
push offset aValue
push esi
push esi
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_79aa0a
loc_79aa08:
xor eax, eax
loc_79aa0a:
cmp eax, esi
mov ecx, dword ptr [ebp - 4]
mov dword ptr [ecx + 020h], eax
je short loc_79aa3e
push 040h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_79aa2f
push dword ptr [ebp - 0Ch]
mov ecx, eax
push ebx
push 4
call near ptr sub_7832c6
jmp short loc_79aa31
loc_79aa2f:
xor eax, eax
loc_79aa31:
cmp eax, esi
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [ecx + 020h]
mov dword ptr [ecx + 8], eax
jne short loc_79aa5c
loc_79aa3e:
mov eax, dword ptr [ebx]
push 1
mov ecx, ebx
call dword ptr [eax]
mov ecx, dword ptr [ebp - 4]
cmp ecx, esi
je near ptr loc_79a8d9
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
jmp near ptr loc_79a8d9
loc_79aa5c:
push dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 8]
call near ptr sub_7931f4
mov eax, dword ptr [ebp - 4]
jmp near ptr loc_79a8db
.text ends
end
