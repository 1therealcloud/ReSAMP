.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _EntryInfoNodePool__allocate:near
extern _EntryInfoNodePool__release:near
extern _ZN18CPtrNodeDoubleLinkdlEPv:near
extern _ZN18CPtrNodeDoubleLinknwEj:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN7CEntity3AddEv:near
extern _ZN7CEntity6RemoveEv:near
extern __ftol2:near
extern _floor:near
extern unk_858b34:byte
extern unk_858b38:byte
public _ZN9CPhysical12RemoveAndAddEv
public loc_54257f
public loc_542635
public loc_542651
public loc_542655
public loc_54267e
public loc_542683
public loc_542685
public loc_54269b
public loc_5426a8
public loc_5426b5
public loc_5426ca
public loc_5426da
public loc_5426ee
public loc_5426f0
public loc_542705
public loc_54271f
public loc_542721
public loc_54273e
public loc_542744
public loc_542765
public loc_542776
public loc_542780
public loc_54278e
public loc_54279b
public loc_5427a8
public loc_5427ca
public loc_5427d6
public loc_5427e2
public loc_5427ef
.text segment byte public use32 'CODE'
_ZN9CPhysical12RemoveAndAddEv:
sub esp, 02Ch
push ebp
mov ebp, ecx
mov eax, dword ptr [ebp + 01Ch]
test ah, 1
je short loc_54257f
call near ptr _ZN7CEntity6RemoveEv
mov ecx, ebp
call near ptr _ZN7CEntity3AddEv
pop ebp
add esp, 02Ch
ret
loc_54257f:
mov eax, dword ptr [ebp]
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 0B0h]
lea ecx, [esp + 02Ch]
push ecx
mov ecx, ebp
mov dword ptr [esp + 014h], edi
call dword ptr [eax + 024h]
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b38]
sub esp, 8
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858b38]
mov ebx, eax
mov dword ptr [esp + 02Ch], ebx
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b38]
mov esi, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 020h], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp esi, eax
mov ecx, esi
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 01Ch], ecx
jg near ptr loc_542776
mov edi, dword ptr [esp + 028h]
loc_542635:
cmp ebx, dword ptr [esp + 018h]
mov edx, ebx
mov dword ptr [esp + 014h], edx
jg near ptr loc_542765
and ecx, 0Fh
shl ecx, 4
mov dword ptr [esp + 020h], ecx
jmp short loc_542655
loc_542651:
mov ecx, dword ptr [esp + 020h]
loc_542655:
mov eax, edx
and eax, 0Fh
add eax, ecx
lea ebx, [eax + eax*2]
xor eax, eax
mov al, byte ptr [ebp + 036h]
lea ebx, [ebx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
and eax, 7
sub eax, 2
je short loc_542683
dec eax
je short loc_54267e
dec eax
jne short loc_542685
lea edi, [ebx + 8]
jmp short loc_542685
loc_54267e:
lea edi, [ebx + 4]
jmp short loc_542685
loc_542683:
mov edi, ebx
loc_542685:
mov edx, dword ptr [esp + 010h]
test edx, edx
je short loc_5426da
mov ecx, dword ptr [edx]
mov eax, dword ptr [edx + 4]
cmp dword ptr [ecx], eax
jne short loc_54269b
mov esi, dword ptr [eax + 4]
mov dword ptr [ecx], esi
loc_54269b:
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je short loc_5426a8
mov esi, dword ptr [eax + 4]
mov dword ptr [ecx + 4], esi
loc_5426a8:
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je short loc_5426b5
mov esi, dword ptr [eax + 8]
mov dword ptr [ecx + 8], esi
loc_5426b5:
mov dword ptr [eax + 8], 0
mov ecx, dword ptr [edi]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_5426ca
mov dword ptr [ecx + 8], eax
loc_5426ca:
mov dword ptr [edi], eax
mov dword ptr [edx + 8], ebx
mov dword ptr [edx], edi
mov edx, dword ptr [edx + 010h]
mov dword ptr [esp + 010h], edx
jmp short loc_542744
loc_5426da:
push 0Ch
call near ptr _ZN18CPtrNodeDoubleLinknwEj
add esp, 4
test eax, eax
je short loc_5426ee
mov dword ptr [eax], ebp
mov esi, eax
jmp short loc_5426f0
loc_5426ee:
xor esi, esi
loc_5426f0:
mov dword ptr [esi + 8], 0
mov eax, dword ptr [edi]
mov dword ptr [esi + 4], eax
mov eax, dword ptr [edi]
test eax, eax
je short loc_542705
mov dword ptr [eax + 8], esi
loc_542705:
push 014h
mov dword ptr [edi], esi
call near ptr _EntryInfoNodePool__allocate
add esp, 4
test eax, eax
je short loc_54271f
mov dword ptr [eax + 8], ebx
mov dword ptr [eax], edi
mov dword ptr [eax + 4], esi
jmp short loc_542721
loc_54271f:
xor eax, eax
loc_542721:
mov dword ptr [eax + 0Ch], 0
mov ecx, dword ptr [ebp + 0B0h]
mov dword ptr [eax + 010h], ecx
mov ecx, dword ptr [ebp + 0B0h]
test ecx, ecx
je short loc_54273e
mov dword ptr [ecx + 0Ch], eax
loc_54273e:
mov dword ptr [ebp + 0B0h], eax
loc_542744:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
inc edx
cmp edx, eax
mov dword ptr [esp + 014h], edx
jle near ptr loc_542651
mov ebx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 01Ch]
loc_542765:
inc ecx
cmp ecx, eax
mov dword ptr [esp + 01Ch], ecx
jle near ptr loc_542635
mov edi, dword ptr [esp + 010h]
loc_542776:
test edi, edi
mov esi, edi
je short loc_5427ef
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_542780:
mov ecx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
cmp dword ptr [ecx], eax
jne short loc_54278e
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx], edx
loc_54278e:
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je short loc_54279b
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
loc_54279b:
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je short loc_5427a8
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
loc_5427a8:
push eax
call near ptr _ZN18CPtrNodeDoubleLinkdlEPv
mov edx, dword ptr [ebp + 0B0h]
mov ecx, esi
lea eax, [esi + 010h]
mov esi, dword ptr [eax]
add esp, 4
cmp edx, ecx
jne short loc_5427ca
mov edx, esi
mov dword ptr [ebp + 0B0h], edx
loc_5427ca:
mov edx, dword ptr [ecx + 0Ch]
test edx, edx
je short loc_5427d6
mov edi, dword ptr [eax]
mov dword ptr [edx + 010h], edi
loc_5427d6:
mov eax, dword ptr [eax]
test eax, eax
je short loc_5427e2
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 0Ch], edx
loc_5427e2:
push ecx
call near ptr _EntryInfoNodePool__release
add esp, 4
test esi, esi
jne short loc_542780
loc_5427ef:
pop edi
pop esi
pop ebx
pop ebp
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
