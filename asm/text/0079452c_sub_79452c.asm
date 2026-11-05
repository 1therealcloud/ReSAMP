.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern ?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z:near
extern _Znwj:near
extern aValue:byte
extern sub_78283c:near
extern sub_783021:near
extern sub_7832fe:near
extern sub_7931f4:near
public sub_79452c
public loc_794546
public loc_794557
public loc_794584
public loc_794586
public loc_7945b0
public loc_7945b2
public loc_7945e4
public loc_7945e6
public loc_79462e
public loc_794630
public loc_794636
public loc_794646
public loc_794652
public loc_794656
public loc_79466f
public loc_794671
public loc_794673
.text segment byte public use32 'CODE'
sub_79452c:
push ebp
mov ebp, esp
sub esp, 0Ch
mov eax, dword ptr [ebp + 8]
push esi
xor esi, esi
cmp eax, esi
mov dword ptr [ebp - 4], ecx
jne short loc_794546
xor eax, eax
jmp near ptr loc_794673
loc_794546:
push ebx
lea ebx, [eax + 010h]
mov eax, dword ptr [ecx + 028h]
push edi
mov dword ptr [ebp - 8], ebx
mov dword ptr [ebp + 8], esi
lea ecx, [eax + 1]
loc_794557:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_794557
sub eax, ecx
lea edi, [eax + 1]
push 050h
mov dword ptr [ebp - 0Ch], edi
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_794584
push ebx
push 1
push esi
push esi
push esi
push esi
mov ecx, eax
call near ptr sub_783021
mov ebx, eax
jmp short loc_794586
loc_794584:
xor ebx, ebx
loc_794586:
cmp ebx, esi
je near ptr loc_794636
push 024h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_7945b0
push 0200h
push 1
push 1
push 0Eh
push 3
mov ecx, eax
call near ptr sub_78283c
jmp short loc_7945b2
loc_7945b0:
xor eax, eax
loc_7945b2:
cmp eax, esi
mov dword ptr [ebx + 010h], eax
je short loc_794636
lea eax, [ebp + 8]
push eax
push edi
call near ptr ?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z
test eax, eax
jl short loc_794636
push 040h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_7945e4
push dword ptr [ebp - 8]
mov ecx, eax
push dword ptr [ebp + 8]
push 5
call near ptr sub_7832fe
jmp short loc_7945e6
loc_7945e4:
xor eax, eax
loc_7945e6:
cmp eax, esi
mov dword ptr [ebx + 020h], eax
je short loc_794636
mov eax, dword ptr [ebp - 4]
mov esi, dword ptr [eax + 028h]
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 0Ch]
mov ecx, dword ptr [ebp - 0Ch]
mov edi, eax
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
push 014h
rep movsb
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_79462e
push offset aValue
push 0
push dword ptr [ebx + 020h]
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_794630
loc_79462e:
xor eax, eax
loc_794630:
test eax, eax
jne short loc_794656
xor esi, esi
loc_794636:
mov eax, dword ptr [ebp + 8]
cmp eax, esi
je short loc_794646
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov dword ptr [ebp + 8], esi
loc_794646:
cmp ebx, esi
je short loc_794652
mov eax, dword ptr [ebx]
push 1
mov ecx, ebx
call dword ptr [eax]
loc_794652:
xor eax, eax
jmp short loc_794671
loc_794656:
mov ecx, dword ptr [ebp - 4]
push ebx
mov dword ptr [ebx + 020h], eax
call near ptr sub_7931f4
mov eax, dword ptr [ebp + 8]
test eax, eax
je short loc_79466f
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_79466f:
mov eax, ebx
loc_794671:
pop edi
pop ebx
loc_794673:
pop esi
leave
ret 4
.text ends
end
