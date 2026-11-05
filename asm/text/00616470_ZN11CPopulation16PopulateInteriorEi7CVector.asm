.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN11CPopulation19RemoveAllRandomPedsEv:near
extern _ZN11CPopulation24GeneratePedsAtAttractorsE7CVectorffffii:near
extern _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb:near
extern _ZN12CAnimManager16GetAnimGroupNameE12AssocGroupId:near
extern _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi:near
extern _ZN9CColStore13LoadCollisionE7CVectorb:near
extern _ZN9CPathFind33GeneratePedCreationCoors_InteriorEffP7CVectorP12CNodeAddressS3_Pf:near
extern _ZN9CPopCycle14FindNewPedTypeEP8ePedTypePibb:near
extern __ftol2:near
extern _animationStyleCount:byte
extern aJogger:byte
extern aMan:byte
extern strcasecmp:near
extern unk_858978:byte
extern unk_858c20:byte
extern unk_858ef0:byte
public _ZN11CPopulation16PopulateInteriorEi7CVector
public loc_61650a
public loc_616516
public loc_6165c0
public loc_6165e0
public loc_6165e1
public loc_6165ea
public loc_616600
public loc_616620
public loc_616621
public loc_61662d
public loc_616633
public loc_61663b
.text segment byte public use32 'CODE'
_ZN11CPopulation16PopulateInteriorEi7CVector:
fld dword ptr [esp + 010h]
sub esp, 024h
fcomp dword ptr ds:[unk_858978]
push ebx
push ebp
push esi
push edi
fnstsw ax
test ah, 5
jnp near ptr loc_61663b
call near ptr _ZN11CPopulation19RemoveAllRandomPedsEv
mov edi, dword ptr [esp + 03Ch]
mov ebx, dword ptr [esp + 040h]
mov esi, dword ptr [esp + 044h]
push 1
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], edi
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], esi
call near ptr _ZN9CColStore13LoadCollisionE7CVectorb
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
mov ebp, dword ptr [esp + 04Ch]
add esp, 014h
test ebp, ebp
jle near ptr loc_61663b
fild dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858ef0]
call near ptr __ftol2
push eax
push 7
push 043160000h
push 0
push 043160000h
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], ebx
mov dword ptr [ecx + 8], esi
call near ptr _ZN11CPopulation24GeneratePedsAtAttractorsE7CVectorffffii
sub ebp, eax
add esp, 024h
xor ecx, ecx
test ebp, ebp
jle near ptr loc_61663b
jmp short loc_616516
loc_61650a:
mov edi, dword ptr [esp + 03Ch]
mov ebx, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 010h]
loc_616516:
cmp ecx, 019h
jge near ptr loc_61663b
mov eax, 0FFFFh
inc ecx
lea edx, [esp + 024h]
push edx
mov word ptr [esp + 01Ch], ax
mov word ptr [esp + 018h], ax
mov dword ptr [esp + 014h], ecx
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 034h]
push edx
push ebx
push edi
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind33GeneratePedCreationCoors_InteriorEffP7CVectorP12CNodeAddressS3_Pf
test al, al
je near ptr loc_616633
push 1
push 1
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 02Ch]
push ecx
call near ptr _ZN9CPopCycle14FindNewPedTypeEP8ePedTypePibb
add esp, 010h
test al, al
je near ptr loc_616633
fld dword ptr [esp + 030h]
mov eax, dword ptr [esp + 01Ch]
fadd dword ptr ds:[unk_858c20]
mov ecx, dword ptr [esp + 020h]
push 1
lea edx, [esp + 02Ch]
push edx
fstp dword ptr [esp + 038h]
push eax
push ecx
call near ptr _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb
add esp, 010h
mov edi, eax
mov ecx, dword ptr [edi + 047Ch]
push 7
dec ebp
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
mov eax, dword ptr ds:[_animationStyleCount]
xor esi, esi
xor bl, bl
test eax, eax
jle short loc_6165ea
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6165c0:
test bl, bl
jne short loc_6165ea
push esi
call near ptr _ZN12CAnimManager16GetAnimGroupNameE12AssocGroupId
push eax
push offset aJogger
call near ptr strcasecmp
add esp, 0Ch
test eax, eax
jne short loc_6165e0
mov bl, 1
jmp short loc_6165e1
loc_6165e0:
inc esi
loc_6165e1:
mov eax, dword ptr ds:[_animationStyleCount]
cmp esi, eax
jl short loc_6165c0
loc_6165ea:
cmp dword ptr [edi + 04D4h], esi
jne short loc_616633
xor esi, esi
xor bl, bl
test eax, eax
jle short loc_616633
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_616600:
test bl, bl
jne short loc_61662d
push esi
call near ptr _ZN12CAnimManager16GetAnimGroupNameE12AssocGroupId
push eax
push offset aMan
call near ptr strcasecmp
add esp, 0Ch
test eax, eax
jne short loc_616620
mov bl, 1
jmp short loc_616621
loc_616620:
inc esi
loc_616621:
cmp esi, dword ptr ds:[_animationStyleCount]
jl short loc_616600
test bl, bl
je short loc_616633
loc_61662d:
mov dword ptr [edi + 04D4h], esi
loc_616633:
test ebp, ebp
jg near ptr loc_61650a
loc_61663b:
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
