.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rx_rxRadixExchangeSort
public loc_810432
public loc_810439
public loc_81043c
public loc_810459
public loc_81046d
public loc_810475
public loc_81047a
public loc_810485
public loc_81048a
public loc_810495
public loc_8104a5
public loc_8104cf
public loc_8104d7
public loc_810504
public loc_810516
public loc_810530
public loc_81054b
public loc_810568
public loc_810572
public loc_810598
public loc_8105af
public loc_8105c7
public loc_8105d6
public loc_8105e2
public loc_8105fd
public loc_810604
public loc_81061b
.text segment byte public use32 'CODE'
__rx_rxRadixExchangeSort:
sub esp, 0194h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 01A4h]
test esi, esi
push edi
je near ptr loc_81061b
mov ebp, dword ptr [esp + 01B4h]
mov edx, dword ptr [esp + 01B0h]
lea eax, [ebp + 4]
cmp eax, edx
ja near ptr loc_81061b
mov eax, dword ptr [esp + 01BCh]
mov ecx, dword ptr [esp + 01B8h]
cmp ecx, eax
jae near ptr loc_81061b
mov edi, dword ptr [esp + 01ACh]
cmp edi, 5
jbe near ptr loc_810530
test eax, eax
je short loc_810439
xor ecx, ecx
shr eax, 1
je short loc_81043c
loc_810432:
inc ecx
shr eax, 1
jne short loc_810432
jmp short loc_81043c
loc_810439:
or ecx, 0FFFFFFFFh
loc_81043c:
dec edi
mov eax, 1
imul edi, edx
add edi, esi
mov dword ptr [esp + 024h], esi
shl eax, cl
mov dword ptr [esp + 028h], edi
lea ebx, [esp + 030h]
mov dword ptr [esp + 02Ch], eax
loc_810459:
mov edi, dword ptr [ebx - 4]
mov esi, dword ptr [ebx - 0Ch]
mov ecx, dword ptr [ebx - 8]
sub ebx, 0Ch
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 014h], edi
loc_81046d:
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 010h], ecx
loc_810475:
test dword ptr [esi + ebp*1], edi
jne short loc_810485
loc_81047a:
add esi, edx
cmp esi, ecx
ja short loc_8104d7
test dword ptr [esi + ebp*1], edi
je short loc_81047a
loc_810485:
test dword ptr [ecx + ebp*1], edi
je short loc_810495
loc_81048a:
sub ecx, edx
cmp esi, ecx
ja short loc_8104d7
test dword ptr [ecx + ebp*1], edi
jne short loc_81048a
loc_810495:
cmp edx, 4
mov eax, esi
jb short loc_8104cf
mov edi, ecx
mov ebx, edx
sub edi, esi
shr ebx, 2
loc_8104a5:
mov ebp, dword ptr [edi + eax*1]
add eax, 4
mov dword ptr [esp + 020h], ebp
mov ebp, dword ptr [eax - 4]
mov dword ptr [edi + eax*1 - 4], ebp
mov ebp, dword ptr [esp + 020h]
mov dword ptr [eax - 4], ebp
dec ebx
jne short loc_8104a5
mov ebp, dword ptr [esp + 01B4h]
mov edi, dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 01Ch]
loc_8104cf:
add esi, edx
sub ecx, edx
cmp esi, ecx
jbe short loc_810475
loc_8104d7:
shr edi, 1
mov dword ptr [esp + 014h], edi
je short loc_810516
add ecx, edx
lea eax, [edx + edx*4]
lea ebx, [eax + ecx*1]
cmp dword ptr [esp + 010h], ebx
mov ebx, dword ptr [esp + 01Ch]
jb short loc_810504
mov dword ptr [ebx], ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [ebx + 4], ecx
mov dword ptr [ebx + 8], edi
add ebx, 0Ch
mov dword ptr [esp + 01Ch], ebx
loc_810504:
mov ecx, esi
mov esi, dword ptr [esp + 018h]
sub ecx, edx
add eax, esi
cmp ecx, eax
jae near ptr loc_81046d
loc_810516:
lea eax, [esp + 024h]
cmp ebx, eax
jne near ptr loc_810459
mov esi, dword ptr [esp + 01A8h]
mov edi, dword ptr [esp + 01ACh]
loc_810530:
cmp edi, 1
jbe near ptr loc_81061b
mov eax, 4
lea ecx, [edi - 1]
cmp ecx, eax
mov dword ptr [esp + 018h], ecx
jae short loc_81054b
mov eax, ecx
loc_81054b:
mov ecx, eax
mov edi, dword ptr [esp + 01A8h]
imul ecx, edx
add ecx, esi
mov esi, eax
dec eax
mov ebx, dword ptr [ecx + ebp*1]
mov ecx, eax
imul ecx, edx
add ecx, edi
add ecx, ebp
loc_810568:
mov edi, dword ptr [ecx]
cmp edi, ebx
jae short loc_810572
mov ebx, edi
mov esi, eax
loc_810572:
mov edi, eax
dec eax
sub ecx, edx
test edi, edi
jne short loc_810568
mov eax, dword ptr [esp + 01A8h]
test esi, esi
je short loc_8105af
imul esi, edx
cmp edx, 4
lea ecx, [esi + eax*1]
jb short loc_8105af
mov esi, edx
sub ecx, eax
shr esi, 2
loc_810598:
mov ebx, dword ptr [eax]
mov edi, dword ptr [ecx + eax*1]
mov dword ptr [ecx + eax*1], ebx
mov dword ptr [eax], edi
add eax, 4
dec esi
jne short loc_810598
mov eax, dword ptr [esp + 01A8h]
loc_8105af:
mov ecx, dword ptr [esp + 018h]
add eax, edx
test ecx, ecx
je short loc_81061b
mov ebx, eax
mov dword ptr [esp + 014h], ecx
sub ebx, edx
add eax, ebp
mov dword ptr [esp + 010h], eax
loc_8105c7:
mov ecx, dword ptr [eax]
mov eax, dword ptr [ebx + ebp*1]
cmp eax, ecx
mov dword ptr [esp + 018h], ecx
mov edi, ebx
jbe short loc_810604
loc_8105d6:
cmp edx, 4
mov eax, edi
jb short loc_8105fd
mov esi, edx
shr esi, 2
loc_8105e2:
mov ebp, dword ptr [eax]
mov ecx, dword ptr [eax + edx*1]
mov dword ptr [eax + edx*1], ebp
mov dword ptr [eax], ecx
add eax, 4
dec esi
jne short loc_8105e2
mov ecx, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 01B4h]
loc_8105fd:
sub edi, edx
cmp dword ptr [edi + ebp*1], ecx
ja short loc_8105d6
loc_810604:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
add eax, edx
add ebx, edx
dec ecx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ecx
jne short loc_8105c7
loc_81061b:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0194h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
