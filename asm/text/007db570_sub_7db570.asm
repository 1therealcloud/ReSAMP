.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aUnknownCompr_1:byte
extern aZlibError:byte
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7debd0:near
extern sub_7dec70:near
extern sub_7dfa90:near
public sub_7db570
public loc_7db5aa
public loc_7db5c2
public loc_7db5ea
public loc_7db609
public loc_7db60e
public loc_7db617
public loc_7db672
public loc_7db686
public loc_7db6e1
public loc_7db6ec
public loc_7db74a
public loc_7db75e
public loc_7db7be
public loc_7db7dc
public loc_7db7ef
public loc_7db80b
.text segment byte public use32 'CODE'
sub_7db570:
mov eax, dword ptr [esp + 010h]
push ebp
mov ebp, dword ptr [esp + 018h]
cmp eax, -1
mov dword ptr [ebp + 0Ch], 0
mov dword ptr [ebp + 8], 0
mov dword ptr [ebp + 010h], 0
mov dword ptr [ebp], 0
jne short loc_7db5aa
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ebp], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [ebp + 4], eax
pop ebp
ret
loc_7db5aa:
push ebx
mov ebx, dword ptr [esp + 0Ch]
cmp eax, 3
jl short loc_7db5c2
push offset aUnknownCompr_1
push ebx
call near ptr sub_7d3510
add esp, 8
loc_7db5c2:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [ebx + 0B0h]
mov dword ptr [ebx + 078h], ecx
mov ecx, dword ptr [ebx + 0ACh]
push esi
mov dword ptr [ebx + 074h], edx
mov dword ptr [ebx + 084h], eax
mov dword ptr [ebx + 080h], ecx
push edi
loc_7db5ea:
lea eax, [ebx + 074h]
push 0
push eax
call near ptr sub_7dfa90
add esp, 8
test eax, eax
je short loc_7db617
mov eax, dword ptr [ebx + 08Ch]
test eax, eax
je short loc_7db609
push eax
jmp short loc_7db60e
loc_7db609:
push offset aZlibError
loc_7db60e:
push ebx
call near ptr sub_7d34f0
add esp, 8
loc_7db617:
mov eax, dword ptr [ebx + 084h]
test eax, eax
jne near ptr loc_7db6e1
mov eax, dword ptr [ebx + 078h]
test eax, eax
je near ptr loc_7db6ec
mov eax, dword ptr [ebp + 8]
mov edi, dword ptr [ebp + 0Ch]
cmp eax, edi
jl short loc_7db686
mov esi, dword ptr [ebp + 010h]
add eax, 4
test esi, esi
mov dword ptr [ebp + 0Ch], eax
mov dword ptr [esp + 01Ch], esi
je short loc_7db672
lea edx, [eax*4]
push edx
push ebx
call near ptr sub_7debd0
mov ecx, edi
mov dword ptr [ebp + 010h], eax
mov edi, eax
mov eax, dword ptr [esp + 024h]
push eax
push ebx
rep movsd
call near ptr sub_7dec70
add esp, 010h
jmp short loc_7db686
loc_7db672:
lea ecx, [eax*4]
push ecx
push ebx
call near ptr sub_7debd0
add esp, 8
mov dword ptr [ebp + 010h], eax
loc_7db686:
mov edx, dword ptr [ebx + 0B0h]
push edx
push ebx
call near ptr sub_7debd0
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [ebp + 010h]
add esp, 8
mov dword ptr [edx + ecx*4], eax
mov eax, dword ptr [ebp + 8]
mov edx, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebx + 0B0h]
mov esi, dword ptr [ebx + 0ACh]
mov edi, dword ptr [edx + eax*4]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebp + 8]
inc eax
mov dword ptr [ebp + 8], eax
mov ecx, dword ptr [ebx + 0B0h]
mov edx, dword ptr [ebx + 0ACh]
mov dword ptr [ebx + 084h], ecx
mov dword ptr [ebx + 080h], edx
loc_7db6e1:
mov eax, dword ptr [ebx + 078h]
test eax, eax
jne near ptr loc_7db5ea
loc_7db6ec:
lea eax, [ebx + 074h]
push 4
push eax
call near ptr sub_7dfa90
add esp, 8
test eax, eax
jne near ptr loc_7db7be
mov eax, dword ptr [ebx + 084h]
test eax, eax
jne short loc_7db6ec
mov eax, dword ptr [ebp + 8]
mov edi, dword ptr [ebp + 0Ch]
cmp eax, edi
jl short loc_7db75e
mov esi, dword ptr [ebp + 010h]
add eax, 4
test esi, esi
mov dword ptr [ebp + 0Ch], eax
mov dword ptr [esp + 01Ch], esi
je short loc_7db74a
shl eax, 2
push eax
push ebx
call near ptr sub_7debd0
mov ecx, edi
mov edi, eax
mov dword ptr [ebp + 010h], eax
rep movsd
mov ecx, dword ptr [esp + 024h]
push ecx
push ebx
call near ptr sub_7dec70
add esp, 010h
jmp short loc_7db75e
loc_7db74a:
lea edx, [eax*4]
push edx
push ebx
call near ptr sub_7debd0
add esp, 8
mov dword ptr [ebp + 010h], eax
loc_7db75e:
mov eax, dword ptr [ebx + 0B0h]
push eax
push ebx
call near ptr sub_7debd0
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [ebp + 010h]
add esp, 8
mov dword ptr [edx + ecx*4], eax
mov eax, dword ptr [ebp + 8]
mov edx, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebx + 0B0h]
mov esi, dword ptr [ebx + 0ACh]
mov edi, dword ptr [edx + eax*4]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebp + 8]
inc eax
mov dword ptr [ebp + 8], eax
mov ecx, dword ptr [ebx + 0B0h]
mov edx, dword ptr [ebx + 0ACh]
mov dword ptr [ebx + 084h], ecx
mov dword ptr [ebx + 080h], edx
jmp near ptr loc_7db6ec
loc_7db7be:
cmp eax, 1
je short loc_7db7ef
mov eax, dword ptr [ebx + 08Ch]
test eax, eax
je short loc_7db7dc
push eax
push ebx
call near ptr sub_7d34f0
add esp, 8
jmp near ptr loc_7db6ec
loc_7db7dc:
push offset aZlibError
push ebx
call near ptr sub_7d34f0
add esp, 8
jmp near ptr loc_7db6ec
loc_7db7ef:
mov ecx, dword ptr [ebx + 0B0h]
mov eax, dword ptr [ebp + 8]
mov ebx, dword ptr [ebx + 084h]
imul eax, ecx
cmp ebx, ecx
pop edi
pop esi
jae short loc_7db80b
sub ecx, ebx
add eax, ecx
loc_7db80b:
pop ebx
pop ebp
ret
db 090h,090h
.text ends
end
